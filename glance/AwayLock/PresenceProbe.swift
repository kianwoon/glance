//
//  PresenceProbe.swift
//  glance
//
//  The camera side of "Lock when you leave": is anyone (or, in "Only me"
//  mode, the enrolled user) in front of the Mac? One short look for the
//  check, then — if that look said "away" — it keeps looking through the
//  countdown, so facing the camera again calls the lock off.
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

    /// Longest a single check looks. Long enough for a webcam to settle its
    /// exposure; a check ends early on the first positive.
    private let window: TimeInterval = 4
    /// Fewer analysed frames than this and the camera didn't really answer
    /// (it started but delivered nothing — e.g. a lid-closed built-in
    /// camera). Also how many fair looks must agree on a stranger.
    private let minimumFrames = 3
    private let framePoll: Duration = .milliseconds(100)

    /// What the last look saw, for the log.
    private(set) var lastLookSummary = ""

    init(pipeline: FaceRecognitionPipeline) {
        self.pipeline = pipeline
    }

    /// Runs one check. Leaves the camera on so `waitForReturn` can carry on
    /// from it; the caller must call `stop()` when done, whatever the result.
    func check(mode: AwayLockPresenceMode) async -> PresenceCheckResult {
        lastLookSummary = "no look"
        let identities = FaceEnrollmentStore.shared.activeIdentities
        // "Only me" with nobody to recognize can't tell you from anyone else.
        if mode == .onlyMe && identities.isEmpty { return .unavailable }

        await camera.start()
        guard camera.isRunning, camera.errorMessage == nil else { return .unavailable }

        var log = LookLog()
        defer { lastLookSummary = log.summary }
        var tally = OnlyMeTally()
        var lastFrameID: UInt64?
        let deadline = Date().addingTimeInterval(window)

        while Date() < deadline {
            // Locked meanwhile (by hand, or by macOS): the question is moot.
            if LockMonitor.isScreenActuallyLocked() { return .unavailable }
            guard let reading = await nextReading(mode: mode, identities: identities, after: &lastFrameID) else { continue }
            log.record(reading)
            switch reading.verdict {
            case .noFace: break
            case .counts, .onlyMe(.me): return .present
            case .onlyMe(let verdict): tally.record(verdict)
            }
        }

        guard log.frames >= minimumFrames else { return .unavailable }
        return tally.result(minimumStrangerFrames: minimumFrames)
    }

    /// Keeps looking after a check that said `reason`, until a face calls
    /// the lock off (true), or the task is cancelled or the camera stops
    /// (false).
    func waitForReturn(mode: AwayLockPresenceMode, reason: PresenceCheckResult) async -> Bool {
        let identities = FaceEnrollmentStore.shared.activeIdentities
        var log = LookLog()
        defer { lastLookSummary = log.summary }
        var lastFrameID: UInt64?

        while !Task.isCancelled, camera.isRunning {
            guard let reading = await nextReading(mode: mode, identities: identities, after: &lastFrameID) else { continue }
            guard !Task.isCancelled else { return false }
            log.record(reading)
            switch reading.verdict {
            case .noFace: break
            case .counts: return true
            case .onlyMe(let verdict):
                if verdict.cancelsCountdown(startedBy: reason) { return true }
            }
        }
        return false
    }

    func stop() {
        camera.stop()
    }

    /// Analyses the newest frame, or returns nil after a short wait when the
    /// camera has nothing new.
    private func nextReading(
        mode: AwayLockPresenceMode, identities: [FaceIdentity], after lastFrameID: inout UInt64?
    ) async -> FrameReading? {
        try? await Task.sleep(for: framePoll)
        guard let frame = camera.currentFrame, frame.id != lastFrameID else { return nil }
        lastFrameID = frame.id
        let pipeline = self.pipeline
        let threshold = GlanceSettings.shared.matchThreshold
        return await Task.detached(priority: .utility) {
            Self.read(frame, mode: mode, identities: identities, pipeline: pipeline, threshold: threshold)
        }.value
    }

    private nonisolated static func read(
        _ frame: CameraFrame, mode: AwayLockPresenceMode, identities: [FaceIdentity],
        pipeline: FaceRecognitionPipeline, threshold: Float
    ) -> FrameReading {
        let faces = (try? FaceDetector.detectFaces(in: frame.image)) ?? []
        guard let largest = FaceRecognitionPipeline.largestFace(in: faces) else {
            return FrameReading(verdict: .noFace)
        }
        guard mode == .onlyMe else { return FrameReading(verdict: .counts) }

        // Same position gates as the unlock scan: big enough, and wholly
        // inside the frame.
        let selected = FaceRecognitionPipeline.selectDominantFace(in: faces, sourceWidth: frame.sourceSize.width)
        let isWellPlaced = ScanFrameReading(faces: faces, selected: selected) == .usable

        let result = try? pipeline.recognize(largest, in: frame)
        let scored = result.map { pipeline.score($0.embedding, against: identities) } ?? []
        let best = scored.map(\.maxSampleSimilarity).max()
        let quality = FaceSample.qualityTier(for: largest.quality)
        let isFairLook = isWellPlaced
            && FrontalPose.contains(yaw: largest.yaw, pitch: largest.pitch)
            && result?.alignmentTier == .fivePoint
            && (quality == .fair || quality == .good)
        let verdict = OnlyMeFrameVerdict.classify(
            matched: pipeline.bestMatch(in: scored, threshold: threshold) != nil,
            bestSimilarity: best,
            matchThreshold: threshold,
            isFairLook: isFairLook
        )
        return FrameReading(
            verdict: .onlyMe(verdict),
            similarity: best,
            width: largest.normalizedBoundingBox.width,
            yaw: largest.yaw,
            pitch: largest.pitch,
            quality: largest.quality
        )
    }

    private nonisolated enum FrameVerdict: Sendable {
        case counts
        case onlyMe(OnlyMeFrameVerdict)
        case noFace
    }

    private nonisolated struct FrameReading: Sendable {
        let verdict: FrameVerdict
        var similarity: Float?
        var width: CGFloat?
        var yaw: Float?
        var pitch: Float?
        var quality: Float?
    }

    /// Tallies a look for its log line, with the measurements of the
    /// best-scoring frame — so a wrong answer names its own cause (turned
    /// away, too far, blurred) instead of only a score.
    private nonisolated struct LookLog {
        private(set) var frames = 0
        private var noFace = 0
        private var anyFace = 0
        private var me = 0
        private var maybeMe = 0
        private var unclear = 0
        private var stranger = 0
        private var best: FrameReading?

        mutating func record(_ reading: FrameReading) {
            frames += 1
            switch reading.verdict {
            case .noFace: noFace += 1
            case .counts: anyFace += 1
            case .onlyMe(.me): me += 1
            case .onlyMe(.maybeMe): maybeMe += 1
            case .onlyMe(.unclear): unclear += 1
            case .onlyMe(.stranger): stranger += 1
            }
            if let similarity = reading.similarity, best?.similarity.map({ similarity > $0 }) ?? true {
                best = reading
            }
        }

        var summary: String {
            func text(_ value: Float?) -> String { value.map { String(format: "%.3f", $0) } ?? "none" }
            return "frames=\(frames) noFace=\(noFace) anyFace=\(anyFace) me=\(me) maybeMe=\(maybeMe) unclear=\(unclear) "
                + "stranger=\(stranger) best=\(text(best?.similarity)) (width=\(text(best?.width.map { Float($0) })) "
                + "yaw=\(text(best?.yaw)) pitch=\(text(best?.pitch)) quality=\(text(best?.quality)))"
        }
    }
}
