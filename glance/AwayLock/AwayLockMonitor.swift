//
//  AwayLockMonitor.swift
//  glance
//
//  Runs "Lock when you leave": watches input idleness, runs a presence
//  check when it's due (`AwayLockSchedule`), and on "away" shows a short
//  countdown in the notch that any input cancels, then locks the screen.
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
    private var timer: Timer?
    private var lastCheckAt: Date?
    private var isBusy = false

    /// How often idleness is sampled. Cheap (one CoreGraphics call); the
    /// camera only runs when a check is actually due.
    private let tickInterval: TimeInterval = 15
    /// Warning before the lock — any keyboard/mouse input cancels it.
    private let countdownSeconds = 10
    private let countdownPoll: Duration = .milliseconds(250)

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
        let result = await probe.check(mode: mode)
        AwayLockLog.logger.info("check: idle=\(Int(idle))s mode=\(mode.rawValue, privacy: .public) result=\(result.logName, privacy: .public)")
        guard result.meansAway else { return }

        await runCountdownThenLock(reason: result, inputWatchStartedAt: checkStartedAt)
    }

    /// - Parameter inputWatchStartedAt: input after this cancels — from the
    ///   start of the camera check, so moving the mouse while the camera is
    ///   looking already counts.
    private func runCountdownThenLock(reason: PresenceCheckResult, inputWatchStartedAt: Date) async {
        let startedAt = Date()
        let countdown = AwayLockCountdown(seconds: countdownSeconds)
        let overlay = NotchOverlayController.shared
        let shown = overlay.presentAwayCountdown(countdown)
        defer { if shown { overlay.dismissAwayCountdown() } }

        while true {
            let now = Date()
            let elapsed = now.timeIntervalSince(startedAt)
            if AwayLockSchedule.inputArrived(since: inputWatchStartedAt, idleSeconds: Self.secondsSinceLastInput(), now: now) {
                AwayLockLog.logger.info("countdown cancelled by input after \(Int(elapsed))s")
                return
            }
            if !GlanceSettings.shared.awayLockEnabled || LockMonitor.isScreenActuallyLocked() {
                AwayLockLog.logger.info("countdown stopped: disabled or already locked")
                return
            }
            let remaining = countdownSeconds - Int(elapsed)
            if remaining <= 0 { break }
            countdown.update(secondsRemaining: remaining)
            try? await Task.sleep(for: countdownPoll)
        }

        if shown { overlay.dismissAwayCountdown(animated: false) }
        let route = ScreenLocker.lockNow()
        AwayLockLog.logger.info("locked: reason=\(reason.logName, privacy: .public) via=\(route, privacy: .public)")
    }
}
