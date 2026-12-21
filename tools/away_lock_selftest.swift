//
//  away_lock_selftest.swift
//  glance (tools)
//
//  Offline checks for "Lock when you leave"'s decision core. No camera, no
//  locking. Compile standalone against the real file:
//
//      swiftc -O -parse-as-library -o /tmp/away_lock_selftest \
//        glance/AwayLock/AwayLockPolicy.swift tools/away_lock_selftest.swift \
//      && /tmp/away_lock_selftest
//

import Foundation

var failures = 0
func check(_ condition: Bool, _ message: String) {
    if condition {
        print("  ok   \(message)")
    } else {
        failures += 1
        print("  FAIL \(message)")
    }
}

@main
enum AwayLockSelfTest {
    static func main() {
        let limit: TimeInterval = 300
        let schedule = AwayLockSchedule(idleLimit: limit)
        let now = Date(timeIntervalSinceReferenceDate: 100_000)

        print("1. When a check is due")
        check(!schedule.isCheckDue(idleSeconds: 299, lastCheckAt: nil, now: now), "not before the idle limit")
        check(schedule.isCheckDue(idleSeconds: 300, lastCheckAt: nil, now: now), "due at the idle limit")
        // Checked 60s ago, still the same idle stretch (idle 360s): wait.
        check(!schedule.isCheckDue(idleSeconds: 360, lastCheckAt: now.addingTimeInterval(-60), now: now),
              "someone found → no re-check until another full interval")
        check(schedule.isCheckDue(idleSeconds: 600, lastCheckAt: now.addingTimeInterval(-300), now: now),
              "long idle (video) → re-check every interval")
        // Checked 100s ago, but input since then (idle only 310s, so the
        // stretch began 310s ago... before the check) — same stretch.
        check(!schedule.isCheckDue(idleSeconds: 310, lastCheckAt: now.addingTimeInterval(-100), now: now),
              "check inside the current stretch counts")
        // Last check was before the current idle stretch began.
        check(schedule.isCheckDue(idleSeconds: 300, lastCheckAt: now.addingTimeInterval(-400), now: now),
              "new idle stretch after input → checked again")

        print("2. Countdown cancel")
        let watchStart = now.addingTimeInterval(-5)
        check(AwayLockSchedule.inputArrived(since: watchStart, idleSeconds: 1, now: now), "input 1s ago cancels")
        check(!AwayLockSchedule.inputArrived(since: watchStart, idleSeconds: 320, now: now), "still idle → keeps counting")

        print("3. Settings values")
        check(AwayLockIdleInterval.allCases.map(\.rawValue) == [2, 5, 10], "idle choices are 2 / 5 / 10 minutes")
        check(AwayLockIdleInterval.fiveMinutes.duration == 300, "5 minutes = 300 s")
        check(AwayLockPresenceMode.allCases.map(\.title) == ["Any face", "Only me"], "presence choices are Any face / Only me")
        check(PresenceCheckResult.nobody.meansAway && PresenceCheckResult.someoneElse.meansAway, "nobody / someone else → lock")
        check(!PresenceCheckResult.present.meansAway && !PresenceCheckResult.unavailable.meansAway,
              "present / camera unavailable → never lock")
        check(!PresenceCheckResult.uncertain.meansAway, "maybe you → never lock")

        print("4. Only me: near miss vs stranger")
        let bar: Float = 0.63
        check(OnlyMeFrameVerdict.classify(matched: false, bestSimilarity: 0.595, matchThreshold: bar) == .maybeMe,
              "0.595 against 0.63 (the 2026-12-21 lockout) → maybe me")
        check(OnlyMeFrameVerdict.classify(matched: false, bestSimilarity: 0.20, matchThreshold: bar) == .stranger,
              "0.20 → stranger")
        check(OnlyMeFrameVerdict.classify(matched: false, bestSimilarity: nil, matchThreshold: bar) == .maybeMe,
              "face too small to recognize → maybe me")
        check(OnlyMeFrameVerdict.classify(matched: true, bestSimilarity: 0.70, matchThreshold: bar) == .me, "match → me")
        check(OnlyMeCheckSummary.result(sawStranger: true, sawMaybeMe: true) == .uncertain,
              "stranger plus a maybe-me frame → don't lock")
        check(OnlyMeCheckSummary.result(sawStranger: true, sawMaybeMe: false) == .someoneElse, "only strangers → lock")
        check(OnlyMeCheckSummary.result(sawStranger: false, sawMaybeMe: false) == .nobody, "no face → nobody")

        print(failures == 0 ? "PASS" : "FAILED: \(failures)")
        exit(failures == 0 ? 0 : 1)
    }
}
