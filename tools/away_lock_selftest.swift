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
        check(AwayLockIdleInterval.from(sliderIndex: 2) == .tenMinutes, "slider stop 3 → 10 minutes")
        check(AwayLockPresenceMode.from(sliderIndex: 1) == .onlyMe, "slider stop 2 → Only me")
        check(PresenceCheckResult.nobody.meansAway && PresenceCheckResult.someoneElse.meansAway, "nobody / someone else → lock")
        check(!PresenceCheckResult.present.meansAway && !PresenceCheckResult.unavailable.meansAway,
              "present / camera unavailable → never lock")

        print(failures == 0 ? "PASS" : "FAILED: \(failures)")
        exit(failures == 0 ? 0 : 1)
    }
}
