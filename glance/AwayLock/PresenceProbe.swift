//
//  PresenceProbe.swift
//  glance
//
//  The camera side of "Lock when you leave": is anyone (or, in "Only me"
//  mode, the enrolled user) in front of the Mac?
//
//  A warning, a beep and a lock are the last resort, so a check tries
//  everything quieter first and stops at the first sign of you:
//    1. a short look with the chosen camera;
//    2. a short look with each of the Mac's other cameras;
//    3. a long look with the chosen camera again.
//  Every look checks all faces in view, and looks for a person when there
//  is no face. Only when all of that says "away" does the countdown start —
//  and the camera keeps looking through that too.
//
//  Owns its own CameraManager rather than borrowing FaceUnlockCoordinator's:
//  the probe runs while the Mac is unlocked, and if the screen locks while
//  it is still looking, its `stop()` must not tear down the unlock scan
//  starting on that same moment.
//

import AVFoundation
import CoreGraphics
import Foundation

@MainActor
final class PresenceProbe {
    private let camera = CameraManager()
    private let pipeline: FaceRecognitionPipeline

    /// A short look. Long enough for a webcam to settle its exposure.
    private let shortLook: TimeInterval = 4
    /// The last silent look: time for someone reading or looking down to
    /// move their head.
    private let longLook: TimeInterval = 15
    /// Fewer analysed frames than this and the camera didn't really answer
    /// (it started but delivered nothing). Also how many frames must agree
    /// before a stranger, or anyone at all, counts.
    private let minimumFrames = 3
    private let framePoll: Duration = .milliseconds(100)

    /// What the last check or countdown saw, for the log.
    private(set) var lastLookSummary = ""

    init(pipeline: FaceRecognitionPipeline) {
        self.pipeline = pipeline
    }

    /// Runs one check. Leaves the camera on so `waitForReturn` can carry on
    /// from it; the caller must call `stop()` when done, whatever the result.
    ///
    /// - Parameter inputArrived: whether the keyboard or mouse was used
    ///   since the check began, which ends it.
    func check(mode: AwayLockPresenceMode, inputArrived: () -> Bool) async -> PresenceCheckResult {
        lastLookSummary = "no look"
        // "Only me" with nobody to recognize can't tell you from anyone else.
        if mode == .onlyMe && FaceEnrollmentStore.shared.activeIdentities.isEmpty { return .unavailable }

        var log = LookLog()
        var tally = PresenceTally()
        defer { lastLookSummary = log.summary }

        await camera.start()
        guard camera.isRunning, camera.errorMessage == nil else { return .unavailable }
        log.beginLook("short")
        if let ended = await look(for: shortLook, mode: mode, tally: &tally, log: &log, inputArrived: inputArrived) {
            return ended
        }
        guard log.frames >= minimumFrames else { return .unavailable }
        guard tally.result(minimumFrames: minimumFrames).meansAway else { return tally.result(minimumFrames: minimumFrames) }

        let otherDevices = CameraDeviceCatalog.otherDevices()
        for device in otherDevices {
            camera.stop()
            await camera.start(with: device)
            // A camera that won't start has no say.
            guard camera.isRunning, camera.errorMessage == nil else { continue }
            log.beginLook("other")
            if let ended = await look(for: shortLook, mode: mode, tally: &tally, log: &log, inputArrived: inputArrived) {
                return ended
            }
            guard tally.result(minimumFrames: minimumFrames).meansAway else { return tally.result(minimumFrames: minimumFrames) }
        }

        // Back to the chosen camera, even if no other one started.
        if !otherDevices.isEmpty {
            camera.stop()
            await camera.start()
            guard camera.isRunning, camera.errorMessage == nil else { return .unavailable }
        }
        log.beginLook("long")
        let framesBeforeLongLook = log.frames
        if let ended = await look(
            for: longLook, mode: mode, tally: &tally, log: &log, stopsOnceNotAway: true, inputArrived: inputArrived
        ) {
            return ended
        }
        guard log.frames - framesBeforeLongLook >= minimumFrames else { return .unavailable }
        return tally.result(minimumFrames: minimumFrames)
    }

    /// Looks with the running camera, adding to `tally`. Returns a result
    /// only when the whole check is over; nil means "nothing decisive".
    private func look(
        for duration: TimeInterval, mode: AwayLockPresenceMode, tally: inout PresenceTally, log: inout LookLog,
        stopsOnceNotAway: Bool = false, inputArrived: () -> Bool
    ) async -> PresenceCheckResult? {
        var lastFrameID: UInt64?
        let deadline = Date().addingTimeInterval(duration)
        while Date() < deadline {
            // Locked meanwhile (by hand, or by macOS): the question is moot.
            if LockMonitor.isScreenActuallyLocked() { return .unavailable }
            if inputArrived() { return .interrupted }
            guard let reading = await nextReading(mode: mode, after: &lastFrameID) else { continue }
            log.record(reading)
            switch reading.verdict {
            case .empty: break
            case .facelessPerson: tally.recordFacelessPerson()
            case .anyFace, .onlyMe(.me): return .present
            case .onlyMe(let verdict): tally.record(verdict)
            }
            let soFar = tally.result(minimumFrames: minimumFrames)
            if stopsOnceNotAway, !soFar.meansAway { return soFar }
        }
        return nil
    }

    /// Keeps looking after a check that said `reason`, until someone calls
    /// the lock off (true), or the task is cancelled or the camera stops
    /// (false).
    func waitForReturn(mode: AwayLockPresenceMode, reason: PresenceCheckResult) async -> Bool {
        var log = LookLog()
        log.beginLook("countdown")
        defer { lastLookSummary = log.summary }
        var lastFrameID: UInt64?
        // Someone who can't be recognized: needs several frames, as in a
        // check, so a stray detection in an empty room can't stop the lock.
        var unclearFrames = 0

        while !Task.isCancelled, camera.isRunning {
            guard let reading = await nextReading(mode: mode, after: &lastFrameID) else { continue }
            guard !Task.isCancelled else { return false }
            log.record(reading)
            switch reading.verdict {
            case .empty: continue
            case .anyFace: return true
            case .facelessPerson, .onlyMe(.unclear): unclearFrames += 1
            case .onlyMe(let verdict):
                if verdict.cancelsCountdown(startedBy: reason) { return true }
            }
            if unclearFrames >= minimumFrames,
               OnlyMeFrameVerdict.unclear.cancelsCountdown(startedBy: reason) { return true }
        }
        return false
    }

    func stop() {
        camera.stop()
    }

    /// Analyses the newest frame, or returns nil after a short wait when the
    /// camera has nothing new.
    private func nextReading(mode: AwayLockPresenceMode, after lastFrameID: inout UInt64?) async -> FrameReading? {
        try? await Task.sleep(for: framePoll)
        guard let frame = camera.currentFrame, frame.id != lastFrameID else { return nil }
        lastFrameID = frame.id
        let pipeline = self.pipeline
        let identities = FaceEnrollmentStore.shared.activeIdentities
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
            return FrameReading(verdict: isPersonClose(in: frame) ? .facelessPerson : .empty)
        }
        guard mode == .onlyMe else { return FrameReading(verdict: .anyFace) }

        func judge(_ face: DetectedFace) -> (OnlyMeFrameVerdict, Float?) {
            // Same position gates as the unlock scan: big enough, and wholly
            // inside the frame.
            let selected = FaceRecognitionPipeline.selectDominantFace(in: [face], sourceWidth: frame.sourceSize.width)
            let isWellPlaced = ScanFrameReading(faces: [face], selected: selected) == .usable
            let result = try? pipeline.recognize(face, in: frame)
            let scored = result.map { pipeline.score($0.embedding, against: identities) } ?? []
            let best = scored.map(\.maxSampleSimilarity).max()
            let quality = FaceSample.qualityTier(for: face.quality)
            let isFairLook = isWellPlaced
                && FrontalPose.contains(yaw: face.yaw, pitch: face.pitch)
                && result?.alignmentTier == .fivePoint
                && (quality == .fair || quality == .good)
            let verdict = OnlyMeFrameVerdict.classify(
                matched: pipeline.bestMatch(in: scored, threshold: threshold) != nil,
                bestSimilarity: best,
                matchThreshold: threshold,
                isFairLook: isFairLook
            )
            return (verdict, best)
        }

        let (largestVerdict, largestSimilarity) = judge(largest)
        let others = faces
            .filter { $0.normalizedBoundingBox != largest.normalizedBoundingBox }
            .map { (face: $0, judged: judge($0)) }
        // Log the measurements of whichever face scored best.
        var shown = (face: largest, similarity: largestSimilarity)
        for other in others where (other.judged.1 ?? -1) > (shown.similarity ?? -1) {
            shown = (other.face, other.judged.1)
        }
        return FrameReading(
            verdict: .onlyMe(OnlyMeFrameSummary.verdict(largest: largestVerdict, others: others.map(\.judged.0))),
            similarity: shown.similarity,
            width: shown.face.normalizedBoundingBox.width,
            yaw: shown.face.yaw,
            pitch: shown.face.pitch,
            quality: shown.face.quality
        )
    }

    /// Shoulders are at least this many times wider than the face, even
    /// half turned.
    private nonisolated static let shoulderToFaceWidth: CGFloat = 2

    /// Whether a person without a visible face sits as close as the unlock
    /// scan wants a face to be — not someone walking past behind.
    private nonisolated static func isPersonClose(in frame: CameraFrame) -> Bool {
        guard let width = try? FaceDetector.widestPerson(in: frame.image) else { return false }
        let faceWidth = FaceRecognitionPipeline.minimumProminentWidthFraction(sourceWidth: frame.sourceSize.width)
        return width >= faceWidth * shoulderToFaceWidth
    }

    private nonisolated enum FrameVerdict: Sendable {
        case empty
        case facelessPerson
        case anyFace
        case onlyMe(OnlyMeFrameVerdict)
    }

    private nonisolated struct FrameReading: Sendable {
        let verdict: FrameVerdict
        var similarity: Float?
        var width: CGFloat?
        var yaw: Float?
        var pitch: Float?
        var quality: Float?
    }

    /// Tallies a check for its log line, with the measurements of the
    /// best-scoring frame — so a wrong answer names its own cause (turned
    /// away, too far, blurred) instead of only a score.
    private nonisolated struct LookLog {
        private(set) var frames = 0
        private var lookNames: [String] = []
        private var empty = 0
        private var faceless = 0
        private var anyFace = 0
        private var me = 0
        private var maybeMe = 0
        private var unclear = 0
        private var stranger = 0
        private var best: FrameReading?

        mutating func beginLook(_ name: String) { lookNames.append(name) }

        mutating func record(_ reading: FrameReading) {
            frames += 1
            switch reading.verdict {
            case .empty: empty += 1
            case .facelessPerson: faceless += 1
            case .anyFace: anyFace += 1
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
            return "looks=\(lookNames.joined(separator: "+")) frames=\(frames) empty=\(empty) faceless=\(faceless) "
                + "anyFace=\(anyFace) me=\(me) maybeMe=\(maybeMe) unclear=\(unclear) "
                + "stranger=\(stranger) best=\(text(best?.similarity)) (width=\(text(best?.width.map { Float($0) })) "
                + "yaw=\(text(best?.yaw)) pitch=\(text(best?.pitch)) quality=\(text(best?.quality)))"
        }
    }
}
