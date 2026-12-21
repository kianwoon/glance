//
//  PresenceProbe.swift
//  glance
//
//  One short camera look: is anyone (or, in "Only me" mode, the enrolled
//  user) in front of the Mac?
//
//  Owns its own CameraManager rather than borrowing FaceUnlockCoordinator's:
//  the probe runs while the Mac is unlocked, and if the screen locks while
//  it is still looking, its `stop()` must not tear down the unlock scan
//  starting on that same moment.
//

import Foundation
import CoreGraphics

@MainActor
final class PresenceProbe {
    private let camera = CameraManager()
    private let pipeline: FaceRecognitionPipeline

    /// Longest a single check keeps the camera on. Long enough for a webcam
    /// to settle its exposure; a check ends early on the first positive.
    private let window: TimeInterval = 4
    /// Fewer analysed frames than this and the camera didn't really answer
    /// (it started but delivered nothing — e.g. a lid-closed built-in camera).
    private let minimumFrames = 3
    private let framePoll: Duration = .milliseconds(100)

    init(pipeline: FaceRecognitionPipeline) {
        self.pipeline = pipeline
    }

    func check(mode: AwayLockPresenceMode) async -> PresenceCheckResult {
        let identities = FaceEnrollmentStore.shared.activeIdentities
        // "Only me" with nobody to recognize can't tell you from anyone else.
        if mode == .onlyMe && identities.isEmpty { return .unavailable }

        await camera.start()
        defer { camera.stop() }
        guard camera.isRunning, camera.errorMessage == nil else { return .unavailable }

        let threshold = GlanceSettings.shared.matchThreshold
        let pipeline = self.pipeline
        let deadline = Date().addingTimeInterval(window)
        var lastFrameID: UInt64?
        var frames = 0
        var sawFace = false

        while Date() < deadline {
            // Locked meanwhile (by hand, or by macOS): the question is moot.
            if LockMonitor.isScreenActuallyLocked() { return .unavailable }
            guard let frame = camera.currentFrame, frame.id != lastFrameID else {
                try? await Task.sleep(for: framePoll)
                continue
            }
            lastFrameID = frame.id
            frames += 1

            let verdict: FrameVerdict = await Task.detached(priority: .utility) {
                let faces = (try? FaceDetector.detectFaces(in: frame.image)) ?? []
                guard let largest = FaceRecognitionPipeline.largestFace(in: faces) else { return .noFace }
                guard mode == .onlyMe else { return .counts }
                guard let result = try? pipeline.recognize(largest, in: frame) else { return .unrecognized }
                let scored = pipeline.score(result.embedding, against: identities)
                return pipeline.bestMatch(in: scored, threshold: threshold) == nil ? .unrecognized : .counts
            }.value

            switch verdict {
            case .counts: return .present
            case .unrecognized: sawFace = true
            case .noFace: break
            }
            try? await Task.sleep(for: framePoll)
        }

        guard frames >= minimumFrames else { return .unavailable }
        return sawFace ? .someoneElse : .nobody
    }

    private enum FrameVerdict: Sendable {
        case counts, unrecognized, noFace
    }
}
