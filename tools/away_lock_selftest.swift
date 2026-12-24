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
        func classify(_ similarity: Float?, fair: Bool, matched: Bool = false) -> OnlyMeFrameVerdict {
            .classify(matched: matched, bestSimilarity: similarity, matchThreshold: bar, isFairLook: fair)
        }
        check(classify(0.595, fair: true) == .maybeMe, "0.595 against 0.63 (the 2026-12-21 lockout) → maybe me")
        check(classify(0.595, fair: false) == .maybeMe, "near miss on a poor look → still maybe me")
        check(classify(0.447, fair: false) == .unclear, "0.447 on a poor look (the 2026-12-24 lockout) → unclear")
        check(classify(0.20, fair: true) == .stranger, "0.20 on a fair look → stranger")
        check(classify(0.20, fair: false) == .unclear, "0.20 on a poor look → unclear")
        check(classify(nil, fair: false) == .unclear, "face that can't be recognized → unclear")
        check(classify(0.70, fair: false, matched: true) == .me, "match → me, even on a poor look")

        print("5. Only me: folding a check")
        let needed = 3
        func fold(_ verdicts: [OnlyMeFrameVerdict]) -> PresenceCheckResult {
            fold(verdicts, faceless: 0)
        }
        func fold(_ verdicts: [OnlyMeFrameVerdict], faceless: Int) -> PresenceCheckResult {
            var tally = PresenceTally()
            verdicts.forEach { tally.record($0) }
            for _ in 0..<faceless { tally.recordFacelessPerson() }
            return tally.result(minimumFrames: needed)
        }
        let strangers = [OnlyMeFrameVerdict](repeating: .stranger, count: needed)
        check(fold(strangers) == .someoneElse, "enough stranger frames → lock")
        check(fold(strangers + [.unclear]) == .someoneElse, "stranger who also turns away → lock")
        check(fold(strangers + [.maybeMe]) == .uncertain, "strangers plus a maybe-me frame → don't lock")
        check(fold(Array(strangers.dropLast()) + [.unclear]) == .uncertain, "too few stranger frames → don't lock")
        check(fold([.unclear]) == .nobody, "one stray detection in a long look → still nobody")
        check(fold([.maybeMe]) == .uncertain, "a single maybe-me frame → don't lock")
        check(fold([], faceless: needed) == .uncertain, "a person with no visible face → don't lock")
        check(fold([], faceless: 1) == .nobody, "one stray person detection → still nobody")
        check(fold(strangers, faceless: needed) == .someoneElse, "stranger who also hides their face → lock")
        check(!PresenceCheckResult.interrupted.meansAway, "input while looking → never lock")
        check(OnlyMeFrameSummary.verdict(largest: .stranger, others: [.me]) == .me, "you behind someone closer → you")
        check(OnlyMeFrameSummary.verdict(largest: .stranger, others: [.maybeMe]) == .maybeMe, "maybe you behind someone → maybe you")
        check(OnlyMeFrameSummary.verdict(largest: .stranger, others: [.unclear]) == .stranger, "passer-by behind a stranger → stranger")
        check(fold([.unclear, .unclear, .unclear, .unclear]) == .uncertain, "only poor looks → don't lock")
        check(fold([]) == .nobody, "no face → nobody")

        print("6. Camera during the countdown")
        for reason in [PresenceCheckResult.nobody, .someoneElse] {
            check(OnlyMeFrameVerdict.me.cancelsCountdown(startedBy: reason), "you → cancels (\(reason.logName))")
            check(OnlyMeFrameVerdict.maybeMe.cancelsCountdown(startedBy: reason), "maybe you → cancels (\(reason.logName))")
            check(!OnlyMeFrameVerdict.stranger.cancelsCountdown(startedBy: reason), "stranger → keeps counting (\(reason.logName))")
        }
        check(OnlyMeFrameVerdict.unclear.cancelsCountdown(startedBy: .nobody), "empty chair, then an unclear face → cancels")
        check(!OnlyMeFrameVerdict.unclear.cancelsCountdown(startedBy: .someoneElse), "stranger turning away → keeps counting")

        print("7. Beeps before the lock")
        var lastBeep: Int?
        var beeps: [Int] = []
        // Four polls a second, as the countdown does.
        for second in stride(from: 10, through: 0, by: -1) {
            for _ in 0..<4 where AwayLockBeepSchedule.isBeepDue(secondsRemaining: second, lastBeepSecond: lastBeep) {
                beeps.append(second)
                lastBeep = second
            }
        }
        check(beeps == [5, 4, 3, 2, 1], "one beep a second over the last 5 seconds, none before")

        print(failures == 0 ? "PASS" : "FAILED: \(failures)")
        exit(failures == 0 ? 0 : 1)
    }
}
