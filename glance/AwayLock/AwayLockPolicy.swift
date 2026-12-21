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

    var sliderIndex: Double { Double(Self.allCases.firstIndex(of: self) ?? 0) }

    static func from(sliderIndex: Double) -> Self {
        let clamped = Int(sliderIndex.rounded())
        return allCases.indices.contains(clamped) ? allCases[clamped] : .fiveMinutes
    }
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

    var sliderIndex: Double { Double(Self.allCases.firstIndex(of: self) ?? 0) }

    static func from(sliderIndex: Double) -> Self {
        let clamped = Int(sliderIndex.rounded())
        return allCases.indices.contains(clamped) ? allCases[clamped] : .anyFace
    }
}

/// What one camera presence check saw.
nonisolated enum PresenceCheckResult: Equatable {
    /// Someone who counts under the active mode is in front of the Mac.
    case present
    /// No face at all for the whole check.
    case nobody
    /// Faces were seen, but none recognized ("Only me" mode only).
    case someoneElse
    /// The camera couldn't answer (no device, denied, failed to start).
    case unavailable

    /// Whether this result starts the lock countdown.
    var meansAway: Bool { self == .nobody || self == .someoneElse }

    var logName: String {
        switch self {
        case .present: return "present"
        case .nobody: return "nobody"
        case .someoneElse: return "someoneElse"
        case .unavailable: return "unavailable"
        }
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
