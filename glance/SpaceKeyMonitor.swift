//
//  SpaceKeyMonitor.swift
//  glance
//
//  Detects any key press or mouse button click on the lock screen — the one
//  place normal keyboard observation can't reach.
//
//  The lock screen runs under Secure Event Input, which makes the
//  WindowServer route keys straight to the secure password field and
//  suppress every event-tap/`NSEvent`-monitor path. IOKit HID reads the raw
//  device stream *below* that boundary, which is the only way to see the
//  keypress there — and is why it's gated behind TCC.
//
//  PERMISSION, and why glance never appears under Input Monitoring:
//  the gate is `kTCCServiceListenEvent`, but TCC resolves that check against
//  `kTCCServiceAccessibility` first and answers "granted" if the app holds
//  Accessibility. glance already requires Accessibility to type the password
//  (`KeystrokeInjector`), so `IOHIDCheckAccess` returns `.granted` without
//  ever consulting the Input Monitoring record — which means glance is never
//  registered in, and will never show up under, System Settings → Privacy &
//  Security → Input Monitoring. That absence is correct, not a bug: an app
//  only lands in that list if it asks for HID access *without* Accessibility.
//
//  Isolated to this one file with a graceful-degradation stance (same as
//  NotchSkyLight's private-API isolation): if Input Monitoring isn't granted
//  the "On space" trigger stays inert rather than crashing.
//
//  KARABINER / EXCLUSIVE ACCESS: opening the HID manager against a device
//  that another root process has grabbed exclusively (Karabiner-Elements'
//  grabber takes the physical keyboard) returns `kIOReturnExclusiveAccess`
//  (0xE00002C5). That is not fatal: the manager still opens the devices it
//  *can* reach — including Karabiner's DriverKit VirtualHIDKeyboard, which is
//  a plain Generic Desktop/Keyboard device that our device-level matching
//  already covers — so events keep flowing from those. `IOHIDManagerOpen` is
//  therefore retried with backoff on exclusive access to pick up any devices
//  that free up (or appear) later, and the manager is kept alive regardless so
//  a partially-opened manager is never torn down.
//
//  PRIVACY: this is a "press any key to invoke Face ID" affordance, not a
//  keylogger. The monitor is only ever running while the screen is locked
//  and the user has opted into "On space" (see
//  FaceUnlockCoordinator.updateSpaceMonitor), and the callback inspects
//  nothing but whether the HID element is a keyboard key or a mouse button —
//  no key content is read, stored, or forwarded anywhere.
//

import Foundation
import IOKit.hid
import OSLog

@MainActor
final class SpaceKeyMonitor {
    /// Traces the Input Monitoring handshake, which is otherwise invisible:
    /// TCC decisions happen out of process and failures are silent. Read with
    /// `log stream --predicate 'subsystem == "com.jonathan.glance"'`.
    static let log = Logger(subsystem: "com.jonathan.glance", category: "inputmonitoring")

    /// Runs on the main actor when any key or mouse button is pressed down
    /// (not on release, and not per auto-repeat frame beyond the first down).
    var onPress: ((PressKind) -> Void)?

    /// Which kind of input fired the callback.
    enum PressKind: String {
        case keyboard
        case mouseButton
    }

    private var manager: IOHIDManager?

    /// Retry driving for `kIOReturnExclusiveAccess` on `IOHIDManagerOpen`.
    /// Retrying with a standing manager is harmless: a device that was already
    /// opened stays open, and the call only (re)opens the ones it can.
    private let retryQueue = DispatchQueue(label: "com.jonathan.glance.spacekeymonitor.retry")
    private var retryWorkItem: DispatchWorkItem?
    private let maxOpenRetries = 15
    private let openRetryInterval: TimeInterval = 2
    private var retryCount = 0

    // MARK: - Input Monitoring permission (static — callable without an instance)

    /// The three states TCC actually distinguishes. `denied` matters on its
    /// own: once the user (or a prior silent decision) has said no, no API
    /// can re-prompt — the only route back is System Settings — so the UI
    /// needs to tell those two "not granted" cases apart.
    enum InputMonitoringAccess {
        case granted
        case denied
        case notDetermined
    }

    static var inputMonitoringAccess: InputMonitoringAccess {
        let raw = IOHIDCheckAccess(kIOHIDRequestTypeListenEvent)
        let state: InputMonitoringAccess
        switch raw {
        case kIOHIDAccessTypeGranted: state = .granted
        case kIOHIDAccessTypeDenied: state = .denied
        default: state = .notDetermined
        }
        log.info("checkAccess -> \(String(describing: state), privacy: .public) (raw \(raw.rawValue)), xcodeLaunched=\(isLaunchedByXcode, privacy: .public)")
        return state
    }

    /// True if the app can read the HID keyboard stream. Never prompts.
    ///
    /// In practice this is true whenever Accessibility is granted (see the
    /// file header), so on a working glance install it tracks
    /// `KeystrokeInjector.isAccessibilityTrusted()`.
    static func hasInputMonitoringAccess() -> Bool {
        inputMonitoringAccess == .granted
    }

    /// True when macOS will attribute this process's TCC decisions to a
    /// *different* app — in practice, the app was launched by Xcode's Run
    /// button and inherits Xcode's grants.
    ///
    /// Not the reason glance is absent from the Input Monitoring list (that's
    /// the Accessibility subsumption in the file header), but it does make any
    /// permission reading taken under Xcode untrustworthy: the answer belongs
    /// to Xcode, and a request would register Xcode rather than glance. Test
    /// permission behaviour from an independently launched copy —
    /// `open /path/to/glance.app`, or a build in /Applications.
    ///
    /// Detected via the environment Xcode injects into processes it launches.
    static var isLaunchedByXcode: Bool {
        ProcessInfo.processInfo.environment["__XCODE_BUILT_PRODUCTS_DIR_PATHS"] != nil
    }

    /// Asks for HID listen access.
    ///
    /// Near-always a no-op in glance: the check is already satisfied through
    /// Accessibility, so this returns `true` without prompting and without
    /// registering glance under Input Monitoring. It only does anything for an
    /// install that somehow has no Accessibility grant — in which case the
    /// user needs Accessibility anyway, and the settings notice routes there.
    ///
    /// Skipped under Xcode, where the request would be attributed to Xcode.
    @discardableResult
    static func requestInputMonitoringAccess() -> Bool {
        guard !isLaunchedByXcode else {
            log.error("requestAccess SKIPPED — launched by Xcode, request would be attributed to Xcode")
            return hasInputMonitoringAccess()
        }
        let granted = IOHIDRequestAccess(kIOHIDRequestTypeListenEvent)
        log.info("requestAccess -> \(granted, privacy: .public)")
        return granted
    }

    // MARK: - Lifecycle

    /// Begins listening. Idempotent, and a silent no-op without Input
    /// Monitoring — the caller (FaceUnlockCoordinator) gates on
    /// `hasInputMonitoringAccess()` first, but opening still fails closed if
    /// access was revoked between the check and here.
    func start() {
        let access = IOHIDCheckAccess(kIOHIDRequestTypeListenEvent)
        Self.log.info("start: inputAccess=\(access.rawValue, privacy: .public)")
        guard manager == nil else { return }

        let mgr = IOHIDManagerCreate(kCFAllocatorDefault, IOOptionBits(kIOHIDOptionsTypeNone))
        // Match at the *device* level (matching the existing style) so we
        // receive input from any keyboard/pointer device, then let the value
        // callback decide which element fired:
        //   - keyboards + keypads (Generic Desktop page): any key. Matching
        //     the standard device usages with no vendor filter also covers
        //     virtual keyboards such as Karabiner's VirtualHIDKeyboard, which
        //     presents as a Generic Desktop/Keyboard device.
        //   - mice (Generic Desktop/ Mouse): any of their buttons.
        // A single manager with multiple matching dictionaries still yields one
        // unified input-value stream.
        let matches: [[String: Int]] = [
            [kIOHIDDeviceUsagePageKey: kHIDPage_GenericDesktop, kIOHIDDeviceUsageKey: kHIDUsage_GD_Keyboard],
            [kIOHIDDeviceUsagePageKey: kHIDPage_GenericDesktop, kIOHIDDeviceUsageKey: kHIDUsage_GD_Keypad],
            [kIOHIDDeviceUsagePageKey: kHIDPage_GenericDesktop, kIOHIDDeviceUsageKey: kHIDUsage_GD_Mouse],
        ]
        IOHIDManagerSetDeviceMatchingMultiple(mgr, matches as CFArray)

        // The callback is a capture-less C function; `self` is threaded
        // through the context pointer. `passUnretained` is safe because this
        // object owns `mgr` and always `stop()`s (unregistering) before it's
        // deallocated.
        let context = Unmanaged.passUnretained(self).toOpaque()
        IOHIDManagerRegisterInputValueCallback(mgr, { context, _, _, value in
            guard let context else { return }
            let element = IOHIDValueGetElement(value)
            let page = IOHIDElementGetUsagePage(element)
            let usage = IOHIDElementGetUsage(element)
            let isKeyboardKey = page == UInt32(kHIDPage_KeyboardOrKeypad)
            let isMouseButton = page == UInt32(kHIDPage_Button) && (1...3).contains(Int(usage))
            guard (isKeyboardKey || isMouseButton),
                  IOHIDValueGetIntegerValue(value) == 1 // press/down only
            else { return }
            let monitor = Unmanaged<SpaceKeyMonitor>.fromOpaque(context).takeUnretainedValue()
            let kind: PressKind = isKeyboardKey ? .keyboard : .mouseButton
            // Deliberately no usage/key code: on the lock screen these would
            // be the key codes of a manually typed password.
            SpaceKeyMonitor.log.info("press: \(kind.rawValue, privacy: .public)")
            // Scheduled on the main run loop, so this already fires on the
            // main thread; hop onto the main actor to satisfy isolation.
            Task { @MainActor in monitor.onPress?(kind) }
        }, context)

        IOHIDManagerScheduleWithRunLoop(mgr, CFRunLoopGetMain(), CFRunLoopMode.commonModes.rawValue)

        // Keep the manager alive regardless of the open result: `IOHIDManagerOpen`
        // attempts every matched device and reports the first failure, but the
        // devices it *did* open keep delivering events. Tearing the manager down
        // on any non-zero result would throw away those working devices — most
        // importantly Karabiner's VirtualHIDKeyboard, which stays openable even
        // while Karabiner's root grabber holds the physical keyboard exclusively.
        manager = mgr
        retryCount = 0
        attemptOpen()

        // The only ground truth about HID access — `IOHIDCheckAccess` reports
        // what TCC would allow, this reports what actually happened. Logged
        // because a failure here is otherwise a silent no-op on the lock
        // screen, where nothing is watching.
    }

    /// Opens (or re-opens) the manager, retrying with backoff on exclusive
    /// access. A standing manager re-open is harmless: already-opened devices
    /// stay open and only the ones it can reach are (re)opened.
    private func attemptOpen() {
        guard let mgr = manager else { return }
        let result = IOHIDManagerOpen(mgr, IOOptionBits(kIOHIDOptionsTypeNone))
        Self.log.info("open: result=0x\(String(result, radix: 16), privacy: .public)")

        if result == kIOReturnSuccess {
            if retryCount == 0 {
                Self.log.info("listening for any key/button on the lock screen")
            } else {
                let n = retryCount
                Self.log.info("listening for any key/button on the lock screen (after \(n, privacy: .public) retries)")
            }
            return
        }

        // Exclusive access (0xE00002C5): another process (e.g. Karabiner's root
        // grabber) holds a matched device. This is not fatal — the devices that
        // did open (Karabiner's virtual keyboard among them) still work — so we
        // retry with backoff rather than giving up.
        if result == kIOReturnExclusiveAccess, retryCount < maxOpenRetries {
            retryCount += 1
            let n = retryCount
            let maxN = maxOpenRetries
            let interval = Int(openRetryInterval)
            Self.log.error("IOHIDManagerOpen hit exclusive access (0x\(String(result, radix: 16), privacy: .public)) — retry \(n, privacy: .public)/\(maxN, privacy: .public) in \(interval, privacy: .public)s; listening on the devices that DID open")
            scheduleRetry()
            return
        }

        Self.log.error("IOHIDManagerOpen FAILED (0x\(String(result, radix: 16), privacy: .public)) — key/button presses won't be seen")
    }

    private func scheduleRetry() {
        let work = DispatchWorkItem { [weak self] in
            Task { @MainActor in self?.attemptOpen() }
        }
        retryWorkItem = work
        retryQueue.asyncAfter(deadline: .now() + openRetryInterval, execute: work)
    }

    /// Stops listening. Idempotent.
    func stop() {
        cancelRetries()
        guard let mgr = manager else { return }
        IOHIDManagerUnscheduleFromRunLoop(mgr, CFRunLoopGetMain(), CFRunLoopMode.commonModes.rawValue)
        IOHIDManagerClose(mgr, IOOptionBits(kIOHIDOptionsTypeNone))
        manager = nil
    }

    /// Cancels any in-flight open retry. Called on stop so a retry scheduled by
    /// a previous `start()` can never reopen a torn-down manager or leak a work
    /// item into the next start.
    private func cancelRetries() {
        retryWorkItem?.cancel()
        retryWorkItem = nil
        retryCount = 0
    }

    deinit {
        // `stop()` is main-actor isolated and by construction the monitor is
        // always stopped before teardown (on unlock/disable), so there's
        // nothing to unwind here.
    }
}
