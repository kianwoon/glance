//
//  ScanGuidance.swift
//  glance
//
//  What a single unlock-scan frame says about *where* the user is, and the
//  hint the overlay shows when that keeps being wrong. Before this existed
//  the scan loop folded "nobody there", "face too small to count" and
//  "alignment failed" into one silent nil, so a scan that timed out because
//  the user sat too far back looked exactly like one where nobody was there
//  — both to the user and in the log.
//
//  Three pieces, all pure and main-actor-free so they can be reasoned about
//  in isolation:
//  - `ScanFrameReading` classifies one frame from Vision's detections.
//  - `ScanGuidanceTracker` turns a stream of readings into a hint that only
//    changes once a reading has held for a moment (no flicker).
//  - `ScanStats` tallies a whole scan window for the end-of-scan log line.
//

import CoreGraphics
import Foundation

/// One frame's verdict on the user's position. Computed from *all* detected
/// faces plus the one `FaceRecognitionPipeline.selectDominantFace` picked —
/// the dominant-face filter stays the only gate on what gets recognized;
/// this only explains what it saw.
nonisolated enum ScanFrameReading: Equatable, Sendable {
    /// Vision found no face at all.
    case noFace
    /// A face was found, but every face is narrower than the prominence
    /// cutoff, so none is a candidate. Carries the widest face's width as
    /// a fraction of frame width, for the log.
    case tooFar(largestWidth: CGFloat)
    /// The selected face runs off two opposite edges of the frame — it's
    /// bigger than the frame can hold.
    case tooClose
    /// The selected face runs off one edge of the frame.
    case offCenter
    /// The selected face sits wholly inside the frame and is big enough.
    case usable

    init(faces: [DetectedFace], selected: DetectedFace?) {
        guard !faces.isEmpty else {
            self = .noFace
            return
        }
        guard let selected else {
            let widest = faces.map(\.normalizedBoundingBox.width).max() ?? 0
            self = .tooFar(largestWidth: widest)
            return
        }
        // Vision's normalized box can reach (or pass) the frame edge when
        // the face is cut off; the unit square is the frame itself, so these
        // comparisons need no tuning number.
        let box = selected.normalizedBoundingBox
        let clipsLeft = box.minX <= 0
        let clipsRight = box.maxX >= 1
        let clipsBottom = box.minY <= 0
        let clipsTop = box.maxY >= 1
        if (clipsLeft && clipsRight) || (clipsBottom && clipsTop) {
            self = .tooClose
        } else if clipsLeft || clipsRight || clipsBottom || clipsTop {
            self = .offCenter
        } else {
            self = .usable
        }
    }

    /// The hint this reading asks for, or nil when there's nothing for the
    /// user to fix.
    var guidance: ScanGuidance? {
        switch self {
        case .noFace: return .faceCamera
        case .tooFar: return .moveCloser
        case .tooClose: return .moveBack
        case .offCenter: return .centerFace
        case .usable: return nil
        }
    }
}

/// A hint shown under the live preview while scanning. The wording lives in
/// `Resources/en.lproj/ScanGuidance.strings`, keyed by case name.
nonisolated enum ScanGuidance: String, Equatable, Sendable {
    case faceCamera
    case moveCloser
    case moveBack
    case centerFace

    private static let stringsTable = "ScanGuidance"

    var message: String {
        Bundle.main.localizedString(forKey: rawValue, value: nil, table: Self.stringsTable)
    }

    /// Distance problems are the ones the live preview's target ring is
    /// there to explain — the overlay styles them as warnings.
    var isDistanceProblem: Bool {
        switch self {
        case .moveCloser, .moveBack: return true
        case .faceCamera, .centerFace: return false
        }
    }
}

/// Debounces readings into a displayed hint: a candidate hint (or the
/// absence of one) only becomes the displayed value after it has been seen
/// continuously for `settleInterval`. Single bad frames — a blink, a turn of
/// the head — never reach the screen.
nonisolated struct ScanGuidanceTracker {
    let settleInterval: TimeInterval
    private(set) var displayed: ScanGuidance?
    private var candidate: ScanGuidance?
    private var candidateSince: Date?

    init(settleInterval: TimeInterval) {
        self.settleInterval = settleInterval
    }

    /// Feeds one reading; returns true when `displayed` changed.
    mutating func observe(_ reading: ScanFrameReading, at now: Date) -> Bool {
        let wanted = reading.guidance
        if wanted != candidate || candidateSince == nil {
            candidate = wanted
            candidateSince = now
        }
        guard wanted != displayed,
              let since = candidateSince,
              now.timeIntervalSince(since) >= settleInterval else { return false }
        displayed = wanted
        return true
    }
}

/// Per-scan-window tally, logged once when the window ends so a failed
/// unlock names its own cause ("12 frames, all too far, widest 0.14")
/// instead of just "noResolution".
nonisolated struct ScanStats {
    private(set) var frames = 0
    private(set) var noFace = 0
    private(set) var tooFar = 0
    private(set) var tooClose = 0
    private(set) var offCenter = 0
    private(set) var usable = 0
    /// A face was selected but alignment or embedding failed.
    private(set) var recognitionFailed = 0
    private(set) var belowThreshold = 0
    private(set) var matched = 0
    private(set) var bestScore: Float?
    /// Widest face seen on frames where every face was below the cutoff.
    private(set) var widestTooFar: CGFloat?
    /// The cutoff itself, as a fraction of frame width (it depends on the
    /// capture resolution — see `DetectionDistanceLevel`).
    private(set) var minimumWidth: CGFloat?

    mutating func record(_ reading: ScanFrameReading, minimumWidth: CGFloat) {
        frames += 1
        self.minimumWidth = minimumWidth
        switch reading {
        case .noFace: noFace += 1
        case .tooFar(let width):
            tooFar += 1
            widestTooFar = max(widestTooFar ?? 0, width)
        case .tooClose: tooClose += 1
        case .offCenter: offCenter += 1
        case .usable: usable += 1
        }
    }

    mutating func recordRecognitionFailure() { recognitionFailed += 1 }

    mutating func recordScore(_ score: Float?, matched didMatch: Bool) {
        if let score { bestScore = max(bestScore ?? score, score) }
        if didMatch { matched += 1 } else { belowThreshold += 1 }
    }

    var summary: String {
        let best = bestScore.map { String(format: "%.3f", $0) } ?? "none"
        let widest = widestTooFar.map { String(format: "%.3f", $0) } ?? "none"
        let minimum = minimumWidth.map { String(format: "%.3f", $0) } ?? "none"
        return "frames=\(frames) noFace=\(noFace) tooFar=\(tooFar) (widest=\(widest) min=\(minimum)) "
            + "tooClose=\(tooClose) offCenter=\(offCenter) usable=\(usable) recognitionFailed=\(recognitionFailed) "
            + "belowThreshold=\(belowThreshold) matched=\(matched) bestScore=\(best)"
    }
}
