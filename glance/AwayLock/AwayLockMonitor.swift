//
//  AwayLockMonitor.swift
//  glance
//
//  Runs "Lock when you leave": watches input idleness, runs a presence
//  check when it's due (`AwayLockSchedule`), and on "away" shows a short
//  countdown in the notch that any input — or you facing the camera again —
//  cancels, then locks the screen.
//  One log line per check and per lock/cancel, category "awaylock".
//

import Foundation
import CoreGraphics
import Observation
import os

/// What the notch shows during the countdown.
@Observable
@MainActor
final class AwayLockCountdown {
    private(set) var secondsRemaining: Int

    init(seconds: Int) { secondsRemaining = seconds }

    func update(secondsRemaining: Int) {
        if secondsRemaining != self.secondsRemaining { self.secondsRemaining = secondsRemaining }
    }
}

@MainActor
final class AwayLockMonitor {
    private let probe: PresenceProbe
    private let beep = AwayLockBeep()
    private var timer: Timer?
    private var lastCheckAt: Date?
    private var isBusy = false

    /// How often idleness is sampled. Cheap (one CoreGraphics call); the
    /// camera only runs when a check is actually due.
    private let tickInterval: TimeInterval = 15
    /// Warning before the lock — any keyboard/mouse input cancels it.
    private let countdownSeconds = 10
    private let countdownPoll: Duration = .milliseconds(250)
    private let lockConfirmDelay: Duration = .seconds(2)

    init(pipeline: FaceRecognitionPipeline) {
        probe = PresenceProbe(pipeline: pipeline)
    }

    func start() {
        guard timer == nil else { return }
        let timer = Timer(timeInterval: tickInterval, repeats: true) { [weak self] _ in
            Task { @MainActor in await self?.tick() }
        }
        timer.tolerance = tickInterval / 3
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
    }

    /// Seconds since the last keyboard, mouse or trackpad event.
    nonisolated static func secondsSinceLastInput() -> TimeInterval {
        // `kCGAnyInputEventType` (~0) isn't bridged as a CGEventType case.
        guard let anyInput = CGEventType(rawValue: ~0) else { return 0 }
        return CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: anyInput)
    }

    private func tick() async {
        let settings = GlanceSettings.shared
        guard settings.awayLockEnabled, !isBusy else { return }
        guard !LockMonitor.isScreenActuallyLocked() else {
            // The next unlocked stretch starts fresh.
            lastCheckAt = nil
            return
        }
        // Onboarding owns the notch and the camera.
        guard NotchOverlayController.shared.phase != .onboarding else { return }

        let idle = Self.secondsSinceLastInput()
        let schedule = AwayLockSchedule(idleLimit: settings.awayLockIdleInterval.duration)
        guard schedule.isCheckDue(idleSeconds: idle, lastCheckAt: lastCheckAt, now: Date()) else { return }

        isBusy = true
        defer { isBusy = false }
        let checkStartedAt = Date()
        lastCheckAt = checkStartedAt
        let mode = settings.awayLockPresenceMode
        let result = await probe.check(mode: mode) {
            AwayLockSchedule.inputArrived(since: checkStartedAt, idleSeconds: Self.secondsSinceLastInput(), now: Date())
        }
        defer { probe.stop() }
        AwayLockLog.logger.notice("check: idle=\(Int(idle))s mode=\(mode.rawValue, privacy: .public) result=\(result.logName, privacy: .public) threshold=\(settings.matchThreshold, privacy: .public) \(self.probe.lastLookSummary, privacy: .public)")
        guard result.meansAway else { return }

        await runCountdownThenLock(reason: result, mode: mode, inputWatchStartedAt: checkStartedAt)
    }

    /// - Parameter inputWatchStartedAt: input after this cancels — from the
    ///   start of the camera check, so moving the mouse while the camera is
    ///   looking already counts.
    private func runCountdownThenLock(
        reason: PresenceCheckResult, mode: AwayLockPresenceMode, inputWatchStartedAt: Date
    ) async {
        // Moved during the camera check: nothing to warn about.
        if AwayLockSchedule.inputArrived(since: inputWatchStartedAt, idleSeconds: Self.secondsSinceLastInput(), now: Date()) {
            AwayLockLog.logger.notice("countdown skipped: input during the check")
            return
        }
        let startedAt = Date()
        let countdown = AwayLockCountdown(seconds: countdownSeconds)
        let overlay = NotchOverlayController.shared
        // Never lock without the warning on screen: if the panel is busy
        // (a scan, onboarding), skip this round; the next check retries.
        guard overlay.presentAwayCountdown(countdown) else {
            AwayLockLog.logger.notice("countdown skipped: notch panel busy")
            return
        }
        var lockedNow = false
        defer { if !lockedNow { overlay.dismissAwayCountdown(animated: !LockMonitor.isScreenActuallyLocked()) } }

        // The camera keeps looking while the warning shows: someone reading
        // or watching isn't touching the mouse, but does look up.
        var someoneReturned = false
        let watch = Task { someoneReturned = await probe.waitForReturn(mode: mode, reason: reason) }
        defer { watch.cancel() }
        var lastBeepSecond: Int?

        while true {
            let now = Date()
            let elapsed = now.timeIntervalSince(startedAt)
            if AwayLockSchedule.inputArrived(since: inputWatchStartedAt, idleSeconds: Self.secondsSinceLastInput(), now: now) {
                AwayLockLog.logger.notice("countdown cancelled by input after \(Int(elapsed))s")
                return
            }
            if someoneReturned {
                AwayLockLog.logger.notice("countdown cancelled by camera after \(Int(elapsed))s: \(self.probe.lastLookSummary, privacy: .public)")
                return
            }
            if !GlanceSettings.shared.awayLockEnabled || LockMonitor.isScreenActuallyLocked() {
                AwayLockLog.logger.notice("countdown stopped: disabled or already locked")
                return
            }
            let remaining = countdownSeconds - Int(elapsed)
            if remaining <= 0 { break }
            countdown.update(secondsRemaining: remaining)
            if AwayLockBeepSchedule.isBeepDue(secondsRemaining: remaining, lastBeepSecond: lastBeepSecond) {
                let played = beep.play()
                if lastBeepSecond == nil {
                    AwayLockLog.logger.notice("beeping: \(remaining)s left, sound started=\(played)")
                }
                lastBeepSecond = remaining
            }
            try? await Task.sleep(for: countdownPoll)
        }

        // Release the camera first: the lock-screen scan wants it next.
        watch.cancel()
        probe.stop()
        await watch.value
        // Seen again in the very last moment.
        if someoneReturned {
            AwayLockLog.logger.notice("countdown cancelled by camera at the end: \(self.probe.lastLookSummary, privacy: .public)")
            return
        }
        overlay.dismissAwayCountdown(animated: false)
        lockedNow = true
        let route = ScreenLocker.lockNow()
        AwayLockLog.logger.notice("locked: reason=\(reason.logName, privacy: .public) via=\(route, privacy: .public) countdown \(self.probe.lastLookSummary, privacy: .public)")

        // The private call can report success without locking; confirm.
        try? await Task.sleep(for: lockConfirmDelay)
        if !LockMonitor.isScreenActuallyLocked() {
            AwayLockLog.logger.error("lock not confirmed after \(route, privacy: .public); sleeping the display instead")
            ScreenLocker.sleepDisplay()
        }
    }
}
