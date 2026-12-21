//
//  FaceUnlockCoordinator.swift
//  glance
//
//  Milestone G: connects face recognition to the actual unlock path — the
//  one piece deliberately kept separate through every prior stage of this
//  project. Off by default (`isEnabled = false`); the user opts in only
//  after validating accuracy in Face Lab.
//
//  Delegates the actual keystroke injection to the existing, already-tested
//  `POCController.injectStoredPassword(requireAuthoritativeLock:)` — this
//  coordinator only decides *whether* to unlock (confident + live match),
//  never how. Mirrors POCController's own lock/wake observation pattern
//  (`withObservationTracking`, re-subscribing on every change) with its own
//  `LockMonitor` instance, since the two are deciding different things from
//  the same signal.
//
//  Drives the overlay in its "armed" mode (see NotchOverlayController): once
//  the screen locks and the feature is on, the overlay stays up for the
//  whole lock session — closed and hover-wakeable when idle, open while
//  actively scanning — until the screen unlocks or the feature is disabled.
//
//  Known limitation, surfaced in the UI, not just here: a MacBook webcam has
//  no depth sensor. `LivenessAnalyzer` (see glance/Liveness/): in Heavy
//  mode (the default) a static photo can't produce the required blink/3D-pose
//  cue; Light mode only rejects glare/device-screen tells and does not stop
//  a matte print. It does NOT defeat
//  a *video* replayed on a phone: a real video contains genuine non-rigid
//  facial motion, so nothing here distinguishes it from a live face. That
//  gap needs a dedicated presentation-attack-detection model, not more
//  geometry — weaker than iPhone Face ID in that one respect. A successful
//  spoof here types the real macOS password.
//

import Foundation
import CoreGraphics
import Observation
import os

@Observable
@MainActor
final class FaceUnlockCoordinator {
    private nonisolated static let log = Logger(subsystem: "com.jonathan.glance", category: "unlock")
    private let pocController: POCController
    let lockMonitor = LockMonitor()
    let camera = CameraManager()
    let pipeline = FaceRecognitionPipeline()

    /// Off by default (until GlanceSettings has persisted otherwise).
    /// Setting this to false cancels any in-flight scan and disarms the
    /// overlay immediately. Persisted via GlanceSettings — previously this
    /// reset to `false` on every launch since nothing wrote it anywhere.
    var isEnabled: Bool {
        didSet {
            GlanceSettings.shared.isFaceUnlockEnabled = isEnabled
            if !isEnabled { disarmOverlay() }
        }
    }

    /// Raw cosine threshold — kept independent from Face Lab's own
    /// `threshold` (not read from it) so tuning the debug tool never
    /// silently changes the real unlock gate. Persisted via GlanceSettings.
    var matchThreshold: Float {
        didSet { GlanceSettings.shared.matchThreshold = matchThreshold }
    }
    /// Each scan cycle runs for this long looking for either a confident
    /// live match or a consistently-wrong face before giving up quietly.
    /// Both this and NotchOverlayController's own scanning timeout read the
    /// same setting, which is what keeps the background loop stopping in
    /// step with the UI collapsing.
    private var scanWindowDuration: TimeInterval {
        TimeInterval(GlanceSettings.shared.faceDetectionSeconds)
    }
    /// A face that scores below threshold for this many *consecutive*
    /// frames is treated as "confidently a different person" and shows the
    /// failure animation — a single bad-angle frame from the right person
    /// shouldn't trigger it, so this requires it to persist.
    private let wrongFaceStreakThreshold = 6
    /// Consecutive frames that must match an enrolled identity before the
    /// match counts as ready — a single frame must never unlock.
    private let requiredMatchStreak = 3
    /// Consecutive non-matching frames before liveness evidence is discarded.
    private let livenessResetWrongFaceStreak = 2
    /// How long the periodic-rescan budget lasts, counted from the first
    /// failed attempt of a lock session.
    private let failedRescanBudget: TimeInterval = 120
    /// Gap between periodic rescans after the first retry.
    private let periodicRescanDelay: Duration = .seconds(5)
    /// How long after a successful injection the screen may stay locked
    /// before the stored password is considered rejected.
    private let passwordRejectionCheckDelay: Duration = .seconds(3)
    /// Keyboard presses within this long of the scan cycle starting are
    /// treated as the press that triggered it, not as the user typing.
    private let typingGraceInterval: TimeInterval = 0.3

    private(set) var statusMessage = "Idle"
    private(set) var lastOutcome: String?

    private var hasArmedForCurrentLock = false
    /// Deadline for periodic rescans after a failed attempt — set on the
    /// first failure of a lock session (later failures keep it), cleared
    /// when the lock session resets.
    private var failedRescanDeadline: Date?
    /// Set when the stored password was typed but the screen stayed locked.
    /// Blocks further automatic injection for the rest of the lock session.
    private var injectionBlockedForLockSession = false
    /// Time of the most recent keyboard (not mouse) press seen on the lock screen.
    private var lastKeyboardPressAt: Date?
    /// When the current scan cycle was started.
    private var scanCycleStartedAt = Date.distantPast
    /// True from `startScanCycle()` until the cycle finishes or is superseded.
    private var isScanCycleRunning = false
    /// Set when a scan window skipped injection because the user was typing.
    private var scanPausedForTyping = false
    private var lastSpaceMonitorDecision: Bool?
    private var scanTask: Task<Void, Never>?
    /// Bumped by every `startScanCycle()`. A cycle checks this after each
    /// suspension point and bails the moment it's been superseded — see
    /// `runScanCycle(generation:)` for why cancellation alone isn't enough.
    private var scanGeneration = 0
    /// When the last scan cycle was armed, used to collapse a single wake
    /// into a single arm — see the `.wake` branch of `evaluateTrigger`.
    private var lastArmedAt: ContinuousClock.Instant?
    /// One lid-open emits several wake signals within a few hundred ms of
    /// each other (`LockMonitor` records `.wake` for `screensDidWake`,
    /// `didWake`, *and* `screensaver.didstop`). Anything arriving inside
    /// this window is treated as the same wake rather than a new one.
    private let rearmDebounce: Duration = .seconds(2)
    /// The pending auto-retry, held separately from `scanTask` because it's
    /// scheduled *from inside* the scan task it follows — reusing `scanTask`
    /// would have that task cancel itself before the retry ever ran.
    private var autoRetryTask: Task<Void, Never>?
    /// Gap between attempts when auto-retrying with no UI up — there's no
    /// held failure frame or collapse animation to wait out headlessly, so
    /// this just keeps the camera from restarting in a tight loop.
    private let headlessRetryDelay: Duration = .seconds(1)

    /// Whether this scan cycle should touch the notch/pill overlay at all.
    /// When "Show animation" is off, the whole point is that nothing is
    /// shown — not a silent version of the same UI, no notch/pill presence
    /// whatsoever — so every overlay call in this file is conditioned on
    /// this rather than just skipping the video.
    private var showsUI: Bool { GlanceSettings.shared.showUnlockAnimation }

    /// Lock-screen key/button listener, running only while locked and enabled.
    /// Its callback receives any keyboard or mouse-button press.
    private let spaceKeyMonitor = SpaceKeyMonitor()

    init(pocController: POCController) {
        self.pocController = pocController
        self.isEnabled = GlanceSettings.shared.isFaceUnlockEnabled
        self.matchThreshold = GlanceSettings.shared.matchThreshold
        spaceKeyMonitor.onPress = { [weak self] kind in self?.handleSpaceKeyPress(kind: kind) }
        observeLockAndWakeEvents()
    }

    /// Re-subscribes on every change — `withObservationTracking` only fires
    /// once per registration.
    private func observeLockAndWakeEvents() {
        withObservationTracking {
            _ = lockMonitor.isScreenLocked
            _ = lockMonitor.wakeEventCount
            _ = lockMonitor.isSleeping
            // Also tracked so screensaver-stop and display-only wakes —
            // neither of which touches the three above — still wake this up.
            _ = lockMonitor.eventCount
        } onChange: { [weak self] in
            Task { @MainActor [weak self] in
                self?.observeLockAndWakeEvents()
                // Brief settle delay: right after wake, CGSession's
                // reported state can lag the true state by a beat.
                try? await Task.sleep(nanoseconds: 300_000_000)
                self?.evaluateTrigger()
            }
        }
    }

    private func evaluateTrigger() {
        let screenLocked = LockMonitor.isScreenActuallyLocked()
        let sleeping = lockMonitor.isSleeping
        let enabled = isEnabled
        let lastEvent = String(describing: lockMonitor.lastEvent)
        Self.log.info("evaluateTrigger: lastEvent=\(lastEvent, privacy: .public) locked=\(screenLocked, privacy: .public) sleeping=\(sleeping, privacy: .public) enabled=\(enabled, privacy: .public)")
        guard screenLocked else {
            Self.log.info("evaluateTrigger abort: notLocked")
            hasArmedForCurrentLock = false
            failedRescanDeadline = nil
            injectionBlockedForLockSession = false
            disarmOverlay()
            return
        }
        guard !sleeping else {
            Self.log.info("evaluateTrigger abort: sleeping=true")
            return
        }

        // The Mac waking up — real sleep, display sleep, or the screensaver
        // stopping, `.wake` covers all three (see `LockEventKind.wake`) — is
        // an explicit "let me back in," so clear the rescan budget even if
        // an earlier attempt this lock session already came and went.
        //
        // `isWithinRecentArmBurst` is what keeps *one* lid-open from doing
        // that two or three times: those three signals all fire for a single
        // wake, a few hundred ms apart, and clearing the guard for each of
        // them armed and started a fresh scan cycle every time — cycles that
        // then fought each other over the one shared camera session.
        if lockMonitor.lastEvent == .wake, !isWithinRecentArmBurst {
            hasArmedForCurrentLock = false
            failedRescanDeadline = nil
        }

        // Kept current on every lock/wake event, and before the
        // `hasArmedForCurrentLock` guard below so it isn't skipped once armed
        // — the space monitor's lifetime is tied to "locked + opted in," not
        // to whether an auto-scan already ran this session.
        updateSpaceMonitor()

        let armed = hasArmedForCurrentLock
        guard enabled, !armed else {
            Self.log.info("evaluateTrigger abort: enabled=\(enabled, privacy: .public) alreadyArmed=\(armed, privacy: .public)")
            return
        }
        // Which signal this is, independent of whether the user asked to
        // auto-scan on it. `.screenUnlocked`/`.willSleep`/`nil` never arm
        // anything (handled by the guards above / nil default), regardless
        // of trigger selection.
        guard let signal = requiredTrigger(for: lockMonitor.lastEvent) else {
            Self.log.info("evaluateTrigger abort: noSignal lastEvent=\(lastEvent, privacy: .public)")
            return
        }
        // A specific display was chosen and it isn't connected right now —
        // don't run at all rather than showing up on some other screen.
        // "Main display" (nil) always resolves to something as long as any
        // screen is connected, so this only ever bails for a pinned choice.
        guard NotchGeometry.preferredScreen() != nil else {
            Self.log.info("evaluateTrigger abort: noPreferredScreen")
            return
        }

        guard SecureCredentialManager.isSessionUnlocked else {
            Self.log.info("evaluateTrigger abort: sessionLocked")
            statusMessage = "Face unlock is on, but the session is locked — authenticate once from Password settings first."
            return
        }
        guard SecureCredentialManager.hasStoredPassword() else {
            Self.log.info("evaluateTrigger abort: noStoredPassword")
            statusMessage = "Face unlock is on, but no password is stored yet."
            return
        }
        guard !refusesFallbackEmbedder(context: "evaluateTrigger") else { return }

        // Whether *this specific signal* should also kick off a scan right
        // away, vs. just making the notch/pill available to hover. A
        // deselected trigger no longer means "do nothing" — it means "don't
        // auto-scan for this signal," so the user can still opt in by hand.
        let shouldAutoScan = GlanceSettings.shared.unlockTriggers.contains(signal)
        let uiEnabled = showsUI
        Self.log.info("evaluateTrigger: signal=\(String(describing: signal), privacy: .public) shouldAutoScan=\(shouldAutoScan, privacy: .public) showsUI=\(uiEnabled, privacy: .public)")

        // Headless (no UI at all — see `showsUI`) has nothing to arm and no
        // way to hover, so "armed but not auto-scanning" isn't a state that
        // means anything there. If this signal isn't selected, there's
        // simply nothing to do — and critically, `hasArmedForCurrentLock`
        // must NOT be set, so a later signal that *is* selected can still
        // fire (setting it here would permanently lock out the rest of this
        // lock session, since nothing ever calls `arm()` to reset it).
        guard uiEnabled || shouldAutoScan else {
            Self.log.info("evaluateTrigger abort: noUIAndNoAutoScan signal=\(String(describing: signal), privacy: .public)")
            return
        }

        hasArmedForCurrentLock = true
        lastArmedAt = .now
        Task { [weak self] in
            // Was 1s — that had no measured justification (unlike the 300ms
            // wake-settle delay above, which is backed by pmset/os_log
            // correlation) and was the dominant chunk of the wake→notch
            // delay users could feel. `arm()` only shows a small closed
            // notch silhouette, not the full scan UI, so it doesn't need
            // much of a buffer past the login window's own entrance.
            try? await Task.sleep(nanoseconds: 250_000_000)
            await self?.arm(autoScan: shouldAutoScan)
        }
    }

    /// Whether the last arm was recent enough that a wake signal arriving
    /// now is almost certainly part of the same burst, not a new wake.
    private var isWithinRecentArmBurst: Bool {
        guard let lastArmedAt else { return false }
        return ContinuousClock.now - lastArmedAt < rearmDebounce
    }

    /// Which user-facing trigger a given signal corresponds to, or nil for
    /// signals that shouldn't arm anything on their own. `.screenUnlocked`
    /// and `.willSleep` are handled by the guards above rather than here,
    /// and a nil `lastEvent` (nothing has happened yet this launch) must not
    /// arm — otherwise the very first observation would fire regardless of
    /// what the user selected.
    private func requiredTrigger(for event: LockEventKind?) -> UnlockTrigger? {
        switch event {
        case .wake: return .onWake
        case .screenLocked: return .onLock
        case .screenUnlocked, .willSleep, nil: return nil
        }
    }

    private func disarmOverlay() {
        scanTask?.cancel()
        scanTask = nil
        // Same reason `startScanCycle` bumps it: a cycle suspended at
        // `await camera.start()` will still resume after this runs, and
        // would otherwise sail past its generation check and call
        // `beginScanning()` — re-showing the scan overlay moments after it
        // was torn down. Bumping here makes any in-flight cycle inert.
        scanGeneration &+= 1
        isScanCycleRunning = false
        autoRetryTask?.cancel()
        autoRetryTask = nil
        camera.stop()
        NotchOverlayController.shared.disarm()
        // Covers the paths that don't go through `evaluateTrigger`'s locked
        // branch — chiefly `isEnabled` being switched off, which calls this
        // directly. `updateSpaceMonitor` would also stop it, but stopping
        // here keeps "disarmed" and "not listening for key/button presses" in
        // lockstep.
        spaceKeyMonitor.stop()
    }

    /// Starts or stops the lock-screen key/button listener to match the current
    /// state. Idempotent (both `start()`/`stop()` are), so it's safe to call
    /// on every lock/wake event. Deliberately does NOT prompt for Input
    /// Monitoring — that's the settings UI's job when the user opts in; here
    /// a missing grant just means "don't listen."
    private func updateSpaceMonitor() {
        let enabled = isEnabled
        let locked = LockMonitor.isScreenActuallyLocked()
        let inputAccess = SpaceKeyMonitor.hasInputMonitoringAccess()
        let shouldListen = enabled && locked && inputAccess
        if lastSpaceMonitorDecision != shouldListen {
            Self.log.info("keyMonitor: shouldListen=\(shouldListen, privacy: .public) (enabled=\(enabled, privacy: .public) locked=\(locked, privacy: .public) inputAccess=\(inputAccess, privacy: .public))")
            lastSpaceMonitorDecision = shouldListen
        }
        if shouldListen {
            spaceKeyMonitor.start()
        } else {
            spaceKeyMonitor.stop()
        }
    }

    /// `SpaceKeyMonitor` is a legacy name — it fires on any keypress or
    /// mouse-button press. The same gate chain `evaluateTrigger` runs, then
    /// starts a scan. Independent of `LockMonitor` events — a keypress isn't
    /// a lock/wake signal — so it doesn't touch
    /// `hasArmedForCurrentLock`/`requiredTrigger`.
    private func handleSpaceKeyPress(kind: SpaceKeyMonitor.PressKind) {
        // Recorded before any gate so typing is noticed even when this press
        // doesn't itself start a scan; `observeScanWindow` uses it to avoid
        // injecting over a manually typed password.
        if kind == .keyboard { lastKeyboardPressAt = Date() }
        let enabled = isEnabled
        let screenLocked = LockMonitor.isScreenActuallyLocked()
        let screenPresent = NotchGeometry.preferredScreen() != nil
        let sessionUnlocked = SecureCredentialManager.isSessionUnlocked
        let hasStoredPassword = SecureCredentialManager.hasStoredPassword()
        let scanning = NotchOverlayController.shared.phase == .scanning
        Self.log.info("trigger guards: enabled=\(enabled, privacy: .public) locked=\(screenLocked, privacy: .public) screen=\(screenPresent, privacy: .public) session=\(sessionUnlocked, privacy: .public) stored=\(hasStoredPassword, privacy: .public) scanning=\(scanning, privacy: .public)")

        if !enabled { Self.log.info("guard aborted: enabled=false"); return }
        if !screenLocked { Self.log.info("guard aborted: screenLocked=false"); return }
        if !screenPresent { Self.log.info("guard aborted: screenPresent=false"); return }
        if !sessionUnlocked { Self.log.info("guard aborted: sessionUnlocked=false"); return }
        if !hasStoredPassword { Self.log.info("guard aborted: hasStoredPassword=false"); return }
        if refusesFallbackEmbedder(context: "handleSpaceKeyPress") { return }

        // Already looking — swallow auto-repeat and double-presses, and don't
        // fight an auto-scan already in flight.
        if scanning { Self.log.info("guard aborted: scanning=true"); return }
        // `phase == .scanning` is false headless and before the camera has
        // started, so also check the cycle itself — otherwise every keypress
        // would cancel and restart it.
        if isScanCycleRunning { Self.log.info("guard aborted: scanCycleRunning=true"); return }

        guard showsUI else {
            // Headless: no overlay, just scan.
            startScanCycle()
            return
        }
        if NotchOverlayController.shared.isArmed {
            // The closed pill/notch is already up (armed on the wake/lock
            // event) — expand and scan, exactly like a hover retry.
            startScanCycle()
        } else {
            Task { [weak self] in await self?.arm(autoScan: true) }
        }
    }

    /// `autoScan` is whether the signal that led here is one the user
    /// selected to scan on automatically. Either way the overlay still
    /// arms (shows the closed, hover-reactive notch/pill) — a deselected
    /// trigger only skips the *automatic* scan, so the user can always
    /// hover in to start one by hand if they decide they want to.
    private func arm(autoScan: Bool) async {
        guard LockMonitor.isScreenActuallyLocked() else { return }
        guard showsUI else {
            // Headless has no overlay to arm and no way to hover, so
            // "armed but waiting to be hovered" doesn't apply — by the time
            // we get here `evaluateTrigger()` has already guaranteed
            // `autoScan` is true, so this is just "start scanning."
            startScanCycle()
            return
        }
        NotchOverlayController.shared.arm { [weak self] in
            self?.startScanCycle()
        }
        if autoScan {
            startScanCycle()
        }
    }

    /// Kicks off one scan cycle in the background. Called on arm, and again
    /// every time the overlay hover-activates (waking from closed, or
    /// retrying after a held failure frame).
    private func startScanCycle() {
        scanTask?.cancel()
        scanGeneration &+= 1
        let generation = scanGeneration
        isScanCycleRunning = true
        scanCycleStartedAt = Date()
        scanPausedForTyping = false
        scanTask = Task { [weak self] in
            await self?.runScanCycle(generation: generation)
        }
    }

    /// `generation` is what makes overlapping cycles safe. Cancelling
    /// `scanTask` is not enough on its own: `Task.cancel()` is cooperative,
    /// so a superseded cycle still resumes from whatever it was awaiting and
    /// runs to the end of this function — and every side effect down there
    /// (`camera.stop()`, `beginScanning()`, the auto-retry one-shot) is
    /// global, so it lands on the *newer* cycle instead of on itself.
    ///
    /// That was a real bug, not a theoretical one. `camera.stop()` is the
    /// worst of them: `CameraManager` owns a single shared
    /// `AVCaptureSession` with no reference counting, and both start and
    /// stop are queued onto one serial `sessionQueue`. A superseded cycle's
    /// `stop()` therefore sits in that queue *behind* the newer cycle's
    /// `startRunning()`, and `startRunning()` blocks for the camera's
    /// hardware warm-up (a couple of seconds from cold, e.g. straight out
    /// of sleep). The result: the camera visibly switches on, then dies
    /// seconds later, while the surviving cycle keeps polling a session
    /// that is no longer running and finds no frames — so the scan
    /// animation plays out its full duration and nothing ever unlocks.
    /// True (after logging and setting `statusMessage`) when the pipeline is
    /// on the fallback embedder. Its scores aren't face-identity scores and
    /// the unlock threshold is tuned for ArcFace, so it must never unlock.
    private func refusesFallbackEmbedder(context: String) -> Bool {
        guard pipeline.usingFallbackEmbedder else { return false }
        Self.log.error("\(context, privacy: .public) abort: usingFallbackEmbedder=true")
        statusMessage = "Face model failed to load — face unlock is disabled."
        return true
    }

    private func runScanCycle(generation: Int) async {
        // Only the current generation clears the flag — a superseded cycle
        // must not mark the newer one as finished.
        defer { if generation == scanGeneration { isScanCycleRunning = false } }
        guard LockMonitor.isScreenActuallyLocked() else { return }
        guard !injectionBlockedForLockSession else {
            Self.log.info("scan skipped: injectionBlockedForLockSession")
            statusMessage = "Stored password was rejected — update it in Password settings."
            return
        }
        guard !refusesFallbackEmbedder(context: "runScanCycle") else { return }

        await camera.start()
        guard generation == scanGeneration else { return }

        if let error = camera.errorMessage {
            statusMessage = error
            camera.stop()
            return
        }

        let showsUI = self.showsUI
        if showsUI {
            // The live preview shares this cycle's capture session — no
            // second camera stream. Off in Settings → nil → the still image.
            NotchOverlayController.shared.beginScanning(
                liveCameraSession: GlanceSettings.shared.showCameraPreview ? camera.session : nil
            )
        }
        statusMessage = "Looking for your face…"

        let outcome = await observeScanWindow(
            deadline: Date().addingTimeInterval(scanWindowDuration),
            requireOverlayScanning: showsUI
        )

        // A newer cycle now owns the camera and the overlay — leave both
        // alone, and let its failure path schedule the next rescan.
        guard generation == scanGeneration else { return }

        camera.stop()

        switch outcome {
        case .matched:
            Self.log.info("scanOutcome: matched")
            // The unlock itself already happened inside observeScanWindow
            // (injectStoredPassword) regardless of UI — this only decides
            // whether anything is shown about it.
            if showsUI {
                NotchOverlayController.shared.finish(success: true)
            }
        case .injectionFailed:
            Self.log.error("scanOutcome: injectionFailed")
            // No auto-retry: the face matched, the typing itself failed, and
            // rescanning would just fail the same way.
            statusMessage = "Couldn't enter the password: \(pocController.statusMessage)"
            if showsUI {
                NotchOverlayController.shared.finish(success: false)
            }
        case .consistentlyWrongFace:
            Self.log.info("scanOutcome: consistentlyWrongFace")
            statusMessage = "Face not recognized."
            if showsUI {
                NotchOverlayController.shared.finish(success: false)
                statusMessage = "Face not recognized — hover the notch to try again."
                scheduleAutoRetryIfEnabled(after: NotchOverlayController.shared.failureHoldDuration)
            } else {
                scheduleAutoRetryIfEnabled(after: headlessRetryDelay)
            }
        case .spoofSuspected:
            Self.log.info("scanOutcome: spoofSuspected")
            statusMessage = "Couldn't confirm a live face."
            if showsUI {
                NotchOverlayController.shared.finish(success: false)
                statusMessage = "Couldn't confirm a live face — hover the notch to try again."
                scheduleAutoRetryIfEnabled(after: NotchOverlayController.shared.failureHoldDuration)
            } else {
                scheduleAutoRetryIfEnabled(after: headlessRetryDelay)
            }
        case .noResolution:
            Self.log.info("scanOutcome: noResolution")
            if scanPausedForTyping {
                // The user is typing a password by hand — keep the paused
                // message and don't schedule a rescan over their typing.
                scanPausedForTyping = false
                return
            }
            // A camera failure mid-scan keeps its own message instead of
            // being reported as "No face detected."
            let cameraError = camera.errorMessage
            statusMessage = cameraError ?? "No face detected."
            if showsUI {
                // No explicit collapse call: NotchOverlayController's own
                // scanning timeout (started by beginScanning() above) fires
                // on the same mark and quietly collapses on its own.
                statusMessage = cameraError ?? "No face detected — hover the notch to try again."
                scheduleAutoRetryIfEnabled(after: NotchOverlayController.shared.collapseAnimationDuration)
            } else {
                scheduleAutoRetryIfEnabled(after: headlessRetryDelay)
            }
        }
    }

    /// Schedules the first retry after the outcome's presentation delay, then
    /// periodic five-second rescans while the current lock-session budget lasts.
    private func scheduleAutoRetryIfEnabled(after delay: Duration) {
        guard GlanceSettings.shared.autoRetryOnce else { return }
        let firstRetry = failedRescanDeadline == nil
        // Only the first failure of a lock session sets the deadline; later
        // failures keep it so the budget can actually run out.
        let deadline = failedRescanDeadline ?? Date().addingTimeInterval(failedRescanBudget)
        failedRescanDeadline = deadline
        let retryDelay: Duration = firstRetry ? delay : periodicRescanDelay
        let retrySeconds = Double(retryDelay.components.seconds)
            + Double(retryDelay.components.attoseconds) / 1e18
        let budget = max(0, deadline.timeIntervalSinceNow)
        Self.log.info("rescan: in \(retrySeconds, privacy: .public)s budget=\(budget, privacy: .public)s")

        autoRetryTask?.cancel()
        autoRetryTask = Task { [weak self] in
            try? await Task.sleep(for: retryDelay)
            guard !Task.isCancelled, let self else { return }
            guard let budgetDeadline = self.failedRescanDeadline else {
                Self.log.info("rescan skipped: noBudget")
                return
            }
            guard Date() < budgetDeadline else {
                Self.log.info("rescan skipped: budgetExpired")
                return
            }
            guard LockMonitor.isScreenActuallyLocked(), self.isEnabled else {
                Self.log.info("rescan skipped: lockedOrDisabled")
                return
            }
            if self.showsUI {
                guard NotchOverlayController.shared.phase == .closed else {
                    Self.log.info("rescan skipped: overlayNotClosed")
                    return
                }
            }
            self.startScanCycle()
        }
    }

    /// After a successful injection, waits `passwordRejectionCheckDelay` and,
    /// if the screen is still locked, treats the stored password as rejected
    /// and blocks further automatic injection for this lock session. Runs in
    /// its own Task so the outcome UI isn't held up by the wait.
    private func scheduleRejectedPasswordCheck() {
        let delay = passwordRejectionCheckDelay
        Task { [weak self] in
            try? await Task.sleep(for: delay)
            guard let self, !Task.isCancelled else { return }
            guard LockMonitor.isScreenActuallyLocked() else { return }
            Self.log.error("inject: screen still locked after password entry — stored password rejected")
            self.injectionBlockedForLockSession = true
            self.statusMessage = "Stored password was rejected — update it in Password settings."
        }
    }

    private enum ScanOutcome {
        case matched
        /// A face matched but the password couldn't be typed (or was
        /// aborted). Shown as a failure, but never auto-retried.
        case injectionFailed
        case consistentlyWrongFace
        /// A deny cue fired — glare or a device rectangle — so this
        /// presentation is being actively rejected as a spoof, regardless
        /// of whether it matched. Resolves through the same visible failure
        /// path as `.consistentlyWrongFace`.
        case spoofSuspected
        case noResolution
    }

    /// Runs until either a live match unlocks (`.matched`), the same face
    /// reads as confidently-not-a-match for `wrongFaceStreakThreshold`
    /// consecutive frames (`.consistentlyWrongFace`), a liveness deny cue
    /// fires (`.spoofSuspected`), or `deadline` passes with none of the
    /// above (`.noResolution`).
    ///
    /// Recognition and liveness run **concurrently**, and each latches when
    /// it succeeds: whichever finishes first waits for the other rather
    /// than restarting it, so the unlock fires the moment the second one
    /// lands. Liveness never *fails* the scan by staying undecided — in
    /// Heavy mode a face that never produces a confirm cue simply keeps
    /// being scanned until `deadline`, which is the user's own
    /// face-detection duration.
    ///
    /// `requireOverlayScanning` also bails early if the overlay's own
    /// timeout already collapsed the UI, so this loop never keeps running
    /// invisibly after the notch has visually closed — but only when there
    /// *is* an overlay: headlessly, nothing ever sets `phase` to `.scanning`
    /// in the first place, so requiring it there would make this return
    /// `.noResolution` before ever looking at a frame.
    private func observeScanWindow(deadline: Date, requireOverlayScanning: Bool) async -> ScanOutcome {
        let livenessEnabled = GlanceSettings.shared.livenessChecksEnabled
        let liveness = LivenessAnalyzer()
        liveness.modeProvider = { GlanceSettings.shared.livenessMode }
        var consecutiveWrongFaceFrames = 0
        /// Consecutive frames that matched; `readyMatch` only counts once
        /// this reaches `requiredMatchStreak`. A no-face frame leaves it
        /// alone, a detected non-matching face resets it.
        var consecutiveMatchFrames = 0

        /// The two halves of the gate, latched independently. `readyMatch`
        /// is cleared the moment a detected face *fails* to match, so a
        /// latched match can't be handed to someone who steps in front of
        /// the camera afterwards — the latch only survives frames that keep
        /// agreeing, or frames with no face at all.
        var readyMatch: ScoredIdentity?
        /// Turning liveness off in Settings makes this half permanently
        /// ready, which is exactly what that switch means.
        var livenessConfirmed = !livenessEnabled
        /// Which face (by normalized bounding box) recognition locked onto
        /// last frame — passed back in so `selectDominantFace` stays on the
        /// same person across frames instead of re-picking independently
        /// every frame. This is the fix for two-people-in-frame flip-flop:
        /// see FaceRecognitionPipeline.selectDominantFace for the full story.
        var lastFaceBoundingBox: CGRect?
        /// Reference identity (not equality) of the last frame actually fed
        /// through `recognize()`. `CameraManager` publishes a genuinely new
        /// `CGImage` per captured sample buffer, so this is a cheap, exact
        /// way to tell "the camera hasn't produced a new frame since we
        /// last looked" from "there's a fresh one to process" — without it,
        /// a poll finding the same frame twice would feed the liveness
        /// window a spurious zero-motion sample, corrupting the very signal
        /// this exists to measure.
        var lastProcessedFrameID: UInt64?
        /// Explains the window's outcome in the log — see `ScanStats`.
        var stats = ScanStats()
        defer {
            let summary = stats.summary
            Self.log.info("scanStats: \(summary, privacy: .public)")
        }

        while Date() < deadline, !Task.isCancelled,
              !requireOverlayScanning || NotchOverlayController.shared.phase == .scanning {
            guard LockMonitor.isScreenActuallyLocked() else { return .noResolution }
            // Camera died or was interrupted mid-scan: report that rather
            // than letting the window expire as "No face detected."
            if let cameraError = camera.errorMessage {
                statusMessage = cameraError
                return .noResolution
            }

            guard let frame = camera.currentFrame, frame.id != lastProcessedFrameID else {
                // 20ms rather than the old 150ms: dense enough to keep the
                // liveness window's ~2s sample count high (the whole point
                // of raising the frame rate — see LivenessAnalyzer), short
                // enough to notice a fresh camera frame (~33ms native
                // cadence) with little added latency. The identity check
                // above still guards against reprocessing the same frame
                // twice if this fires faster than a new one arrives.
                try? await Task.sleep(nanoseconds: 20_000_000)
                continue
            }
            lastProcessedFrameID = frame.id

            let pipeline = self.pipeline
            let previousBoundingBox = lastFaceBoundingBox
            // Same work as `pipeline.recognize(in:preferNear:)` — one
            // detection pass, the dominant-face filter, then align+embed —
            // split open so the frame can also be classified (too far, too
            // close, …) without running Vision twice.
            let (reading, framingBox, outcome) = await Task.detached(priority: .userInitiated) { () -> (ScanFrameReading, CGRect?, (FaceRecognitionResult, LivenessFrame)?) in
                let faces = (try? FaceDetector.detectFaces(in: frame.image)) ?? []
                let selected = FaceRecognitionPipeline.selectDominantFace(
                    in: faces, preferNear: previousBoundingBox, sourceWidth: frame.sourceSize.width
                )
                let reading = ScanFrameReading(faces: faces, selected: selected)
                // What the preview frames: the face being recognized, or —
                // when every face is too small to count — the biggest one,
                // so the user can still see themselves.
                let framingBox = (selected ?? FaceRecognitionPipeline.largestFace(in: faces))?.normalizedBoundingBox
                guard let selected, let result = try? pipeline.recognize(selected, in: frame) else {
                    return (reading, framingBox, nil)
                }
                let faceCrop = CameraManager.renderCrop(from: frame, imageRect: result.face.boundingBox)
                return (reading, framingBox, (result, LivenessFeatureExtractor.extract(from: result, frame: frame.image, faceCrop: faceCrop)))
            }.value

            let minimumWidth = FaceRecognitionPipeline.minimumProminentWidthFraction(sourceWidth: frame.sourceSize.width)
            stats.record(reading, minimumWidth: minimumWidth)
            if requireOverlayScanning {
                NotchOverlayController.shared.recordScanReading(
                    reading,
                    faceBox: framingBox,
                    minimumFaceWidth: minimumWidth,
                    frameSize: CGSize(width: frame.image.width, height: frame.image.height)
                )
            }

            guard let (result, livenessFrame) = outcome else {
                if reading == .usable || reading == .tooClose || reading == .offCenter {
                    stats.recordRecognitionFailure()
                }
                consecutiveWrongFaceFrames = 0
                lastFaceBoundingBox = nil
                try? await Task.sleep(nanoseconds: 20_000_000)
                continue
            }
            lastFaceBoundingBox = result.face.normalizedBoundingBox

            // Fed regardless of whether this frame matches anyone, so the
            // window stays dense and liveness stays a genuinely independent
            // gate rather than one starved by recognition's own confidence.
            var confirmingCue: LivenessCue?
            if livenessEnabled {
                let snapshot = liveness.observe(livenessFrame)
                switch snapshot.decision {
                case .denied:
                    // A deny cue overrides everything, including a match
                    // and any confirmation that already happened.
                    lastOutcome = snapshot.decision.denialReason
                    return .spoofSuspected
                case .confirmed(let cue):
                    livenessConfirmed = true
                    confirmingCue = cue
                case .pending:
                    break
                }
            }

            // `activeIdentities`, not `identities`: someone switched off on
            // the Your Face page stays enrolled but must not unlock the Mac.
            let scored = pipeline.score(result.embedding, against: FaceEnrollmentStore.shared.activeIdentities)
            let matched = pipeline.bestMatch(in: scored, threshold: matchThreshold)
            stats.recordScore(scored.first?.centroidSimilarity, matched: matched != nil)

            if let matched {
                consecutiveWrongFaceFrames = 0
                consecutiveMatchFrames += 1
                readyMatch = matched
            } else {
                // A face WAS detected and aligned (result != nil) but didn't
                // match anyone above threshold — only escalate to "wrong
                // face" once this recurs across several consecutive frames,
                // so a single bad-angle read doesn't falsely show the
                // failure animation for the right person.
                readyMatch = nil
                consecutiveMatchFrames = 0
                consecutiveWrongFaceFrames += 1
                // Liveness proven by one face must not be spendable by
                // another — but a single bad-angle frame from the right
                // person shouldn't wipe a blink they already earned, so only
                // a short run of non-matching frames resets it.
                if consecutiveWrongFaceFrames >= livenessResetWrongFaceStreak {
                    liveness.reset()
                    livenessConfirmed = !livenessEnabled
                }
                if consecutiveWrongFaceFrames >= wrongFaceStreakThreshold {
                    return .consistentlyWrongFace
                }
            }

            if let readyMatch, consecutiveMatchFrames >= requiredMatchStreak, livenessConfirmed {
                // The user typing the password by hand must win over face
                // unlock: ignore the press that triggered this cycle (inside
                // the grace window) but yield to anything after it.
                if let lastKey = lastKeyboardPressAt,
                   lastKey > scanCycleStartedAt.addingTimeInterval(typingGraceInterval) {
                    Self.log.info("inject: skipped, keyboard activity during scan")
                    statusMessage = "Typing detected — face unlock paused."
                    scanPausedForTyping = true
                    return .noResolution
                }
                statusMessage = "Recognized — unlocking…"
                let livenessNote = livenessEnabled
                    ? (confirmingCue.map { "live via \($0.title)" } ?? "liveness clear")
                    : "liveness off"
                lastOutcome = "Matched \(readyMatch.identity.name) at \(String(format: "%.3f", readyMatch.centroidSimilarity)), \(livenessNote)."
                Self.log.info("inject: attempting password entry")
                let injected = await pocController.injectStoredPassword(requireAuthoritativeLock: true)
                guard injected else { return .injectionFailed }

                scheduleRejectedPasswordCheck()
                return .matched
            }

            try? await Task.sleep(nanoseconds: 20_000_000)
        }
        return .noResolution
    }
}
