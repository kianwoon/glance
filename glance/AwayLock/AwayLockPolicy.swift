//
//  AwayLockPolicy.swift
//  glance
//
//  "Lock when you leave": the settings types and the pure decision core.
//
//  The trigger is input idleness, not a timer: only once the keyboard and
//  mouse have been quiet for the chosen interval does Glance turn the
//  camera on for a moment to see whether anyone is still there. Someone
//  present resets the clock (reading, watching a video); nobody — or, in
//  "Only me" mode, nobody recognized — starts a short cancellable countdown
//  and then locks the screen. Idleness alone never locks: if the camera
//  can't answer, nothing happens.
//
//  Everything here is free of AppKit/AVFoundation so
//  tools/away_lock_selftest.swift can drive it with synthetic inputs.
//

import Foundation

/// How long the keyboard and mouse must be idle before the presence check.
nonisolated enum AwayLockIdleInterval: Int, CaseIterable, Identifiable {
    case twoMinutes = 2
    case fiveMinutes = 5
    case tenMinutes = 10

    var id: Int { rawValue }
    var title: String { "\(rawValue) min" }
    var duration: TimeInterval { TimeInterval(rawValue) * 60 }
}

/// Who keeps the Mac unlocked during a presence check.
nonisolated enum AwayLockPresenceMode: String, CaseIterable, Identifiable {
    /// Any detected face counts as "someone is here". Never locks you out
    /// because recognition missed you, but a person sitting in your chair
    /// keeps it unlocked.
    case anyFace
    /// Only an enrolled, active identity counts. Also locks when someone
    /// else is at the Mac — and, if recognition misses you, on you.
    case onlyMe

    var id: String { rawValue }

    var title: String {
        switch self {
        case .anyFace: return "Any face"
        case .onlyMe: return "Only me"
        }
    }
}

/// What one camera presence check saw.
nonisolated enum PresenceCheckResult: Equatable {
    /// Someone who counts under the active mode is in front of the Mac.
    case present
    /// No face at all for the whole check.
    case nobody
    /// Only faces that are clearly not an enrolled person ("Only me" mode).
    case someoneElse
    /// A face that might be you — a near miss, or one too small or blurred
    /// to recognize ("Only me" mode). Never locks: a dim room lowers your
    /// own score, and locking on a maybe would lock you out of your own Mac.
    case uncertain
    /// The camera couldn't answer (no device, denied, failed to start).
    case unavailable
    /// Keyboard or mouse input arrived while looking: someone is here.
    case interrupted

    /// Whether this result starts the lock countdown.
    var meansAway: Bool { self == .nobody || self == .someoneElse }

    var logName: String {
        switch self {
        case .present: return "present"
        case .nobody: return "nobody"
        case .someoneElse: return "someoneElse"
        case .uncertain: return "uncertain"
        case .unavailable: return "unavailable"
        case .interrupted: return "interrupted"
        }
    }
}

/// How one frame's face scored against the enrolled identities in "Only me"
/// mode.
nonisolated enum OnlyMeFrameVerdict: Equatable {
    /// Matched — the same bar face unlock uses.
    case me
    /// Below the match bar but within `strangerMargin` of it: probably you
    /// in poor light or at an angle.
    case maybeMe
    /// A face is there, but this frame can't say whose: it scored low while
    /// turned away, too far, cut off by the frame edge or blurred — and all
    /// of those lower your own score as much as anyone's.
    case unclear
    /// Far enough below the bar, in a frame good enough to judge, that it
    /// isn't an enrolled person.
    case stranger

    /// How far below the match threshold a face must score before it counts
    /// as someone else. Your own near-misses in dim light measured 0.595
    /// against a 0.63 bar (2026-12-21 log), so the band must comfortably
    /// cover that. Not yet measured against real other people — the
    /// `check:` log line records `best=` so this can be tuned from data.
    static let strangerMargin: Float = 0.18

    /// - Parameters:
    ///   - matched: whether `FaceRecognitionPipeline.bestMatch` accepted it.
    ///   - bestSimilarity: the highest similarity to any enrolled sample, or
    ///     nil when the face couldn't be recognized at all.
    ///   - isFairLook: whether the frame showed the face well enough for a
    ///     low score to mean "someone else". A match needs no such check.
    ///     Without it, sitting at the Mac but looking away from the camera
    ///     scored 0.447 and locked (2026-12-24 log); facing the camera
    ///     seconds later scored 0.716.
    static func classify(matched: Bool, bestSimilarity: Float?, matchThreshold: Float, isFairLook: Bool) -> Self {
        if matched { return .me }
        guard let bestSimilarity else { return .unclear }
        if bestSimilarity >= matchThreshold - strangerMargin { return .maybeMe }
        return isFairLook ? .stranger : .unclear
    }

    /// Whether seeing this during the lock countdown calls the lock off.
    /// The countdown started because of `reason`, so it stops once that no
    /// longer holds: for an empty chair, any face that might be you; for a
    /// stranger, only a face that scores like you — a stranger turning
    /// their head is still a stranger.
    func cancelsCountdown(startedBy reason: PresenceCheckResult) -> Bool {
        switch self {
        case .me, .maybeMe: return true
        case .unclear: return reason == .nobody
        case .stranger: return false
        }
    }
}

/// Folds every face in one frame into one verdict: you anywhere in the
/// frame beats whoever is closest to the camera. Otherwise the largest face
/// speaks for the frame, so a blurry passer-by can't excuse a stranger.
nonisolated enum OnlyMeFrameSummary {
    static func verdict(largest: OnlyMeFrameVerdict, others: [OnlyMeFrameVerdict]) -> OnlyMeFrameVerdict {
        let all = [largest] + others
        if all.contains(.me) { return .me }
        if all.contains(.maybeMe) { return .maybeMe }
        return largest
    }
}

/// Counts a check's frame verdicts, across all its looks and cameras, and
/// folds them into one answer. The Mac only locks on a stranger when
/// several fair looks agree and none of them scored like you, and only on
/// an empty chair when no look found a face or a person.
nonisolated struct PresenceTally {
    /// Frames with a person in them but no visible face — looking down,
    /// turned away. Counted in both presence modes.
    private(set) var faceless = 0
    private(set) var maybeMe = 0
    private(set) var unclear = 0
    private(set) var stranger = 0

    mutating func record(_ verdict: OnlyMeFrameVerdict) {
        switch verdict {
        case .me: break // ends the check at once, nothing to fold
        case .maybeMe: maybeMe += 1
        case .unclear: unclear += 1
        case .stranger: stranger += 1
        }
    }

    mutating func recordFacelessPerson() { faceless += 1 }

    /// - Parameter minimumFrames: how many frames must show a stranger, or
    ///   anyone at all, before that counts — over a long look, a stray
    ///   false detection in an empty room is likely.
    func result(minimumFrames: Int) -> PresenceCheckResult {
        if maybeMe > 0 { return .uncertain }
        if stranger >= minimumFrames { return .someoneElse }
        return stranger + unclear + faceless >= minimumFrames ? .uncertain : .nobody
    }
}

/// When the lock countdown beeps: once a second over its last seconds. The
/// silent start gives you a chance to react to the notch alone; the beeps
/// leave time to look up before the lock.
nonisolated enum AwayLockBeepSchedule {
    static let finalSeconds = 5

    /// - Parameter lastBeepSecond: `secondsRemaining` at the previous beep.
    static func isBeepDue(secondsRemaining: Int, lastBeepSecond: Int?) -> Bool {
        secondsRemaining > 0 && secondsRemaining <= finalSeconds && secondsRemaining != lastBeepSecond
    }
}

/// When to run the next presence check, given how long input has been idle.
///
/// A check is due once input has been idle for `idleLimit`, and — if the
/// last check found someone during this same idle stretch — again every
/// further `idleLimit` (someone watching a long video gets a brief camera
/// check every few minutes, not a lock and not a constant camera).
nonisolated struct AwayLockSchedule {
    let idleLimit: TimeInterval

    /// - Parameters:
    ///   - idleSeconds: seconds since the last keyboard/mouse input.
    ///   - lastCheckAt: when the previous check ran, if any.
    ///   - now: the current time.
    func isCheckDue(idleSeconds: TimeInterval, lastCheckAt: Date?, now: Date) -> Bool {
        guard idleSeconds >= idleLimit else { return false }
        guard let lastCheckAt else { return true }
        let idleStartedAt = now.addingTimeInterval(-idleSeconds)
        // The last check belongs to an earlier idle stretch (there was
        // input since): this stretch hasn't been checked yet.
        if lastCheckAt < idleStartedAt { return true }
        return now.timeIntervalSince(lastCheckAt) >= idleLimit
    }

    /// Whether input arrived after `since` — i.e. the countdown is cancelled.
    static func inputArrived(since: Date, idleSeconds: TimeInterval, now: Date) -> Bool {
        now.addingTimeInterval(-idleSeconds) > since
    }
}
