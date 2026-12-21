//
//  PermissionRepair.swift
//  glance
//
//  One-click recovery for the two permissions face unlock depends on:
//  Accessibility (to type the password) and Input Monitoring (to see a
//  keypress on the lock screen).
//
//  Why a plain "request again" isn't enough: macOS ties each grant to the
//  code signature that received it. After glance is signed differently
//  (e.g. a new certificate), the old record still says "allowed" in System
//  Settings but no longer matches, so the app is treated as not allowed —
//  and because a record exists, macOS won't prompt again. Clearing glance's
//  own records with `tccutil reset` (current user, glance's bundle only)
//  lets the next request create a fresh one for the current signature.
//
//  An app can never grant itself these permissions: the user still flips
//  the switch in System Settings. This only gets them there with glance
//  correctly listed.
//

import AppKit
import OSLog

@MainActor
enum PermissionRepair {
    private static let log = Logger(subsystem: Bundle.main.bundleIdentifier ?? "", category: "permissions")
    private static let tccutilPath = "/usr/bin/tccutil"

    /// The TCC service names `tccutil` takes for each permission.
    private enum Service: String, CaseIterable {
        case accessibility = "Accessibility"
        case inputMonitoring = "ListenEvent"
    }

    static var isAccessibilityGranted: Bool { KeystrokeInjector.isAccessibilityTrusted() }
    static var isInputMonitoringGranted: Bool { SpaceKeyMonitor.inputMonitoringAccess == .granted }

    /// True when face unlock can't fully work for lack of a permission.
    static var needsRepair: Bool { !isAccessibilityGranted || !isInputMonitoringGranted }

    /// Clears glance's stale records for whichever permissions are missing,
    /// asks again, and opens the Accessibility pane.
    static func repair() {
        let missing = Service.allCases.filter { service in
            switch service {
            case .accessibility: return !isAccessibilityGranted
            case .inputMonitoring: return !isInputMonitoringGranted
            }
        }
        log.info("repair: missing=\(missing.map(\.rawValue).joined(separator: ","), privacy: .public)")

        if let bundleID = Bundle.main.bundleIdentifier {
            for service in missing {
                reset(service, bundleID: bundleID)
            }
        }

        // Fresh requests now that no stale record blocks them. The
        // Accessibility one shows macOS's own "Open System Settings" alert.
        if missing.contains(.inputMonitoring) {
            SpaceKeyMonitor.requestInputMonitoringAccess()
        }
        if missing.contains(.accessibility) {
            KeystrokeInjector.promptForAccessibility()
        }
        openPrivacyPane(missing.contains(.accessibility) ? "Privacy_Accessibility" : "Privacy_ListenEvent")
        relaunchOnceGranted()
    }

    /// How long to wait for the user to switch Accessibility on, and how
    /// often to look.
    private static let grantWaitLimit: Duration = .seconds(300)
    private static let grantPoll: Duration = .seconds(1)
    private static var waitTask: Task<Void, Never>?

    /// Accessibility takes effect live, but the keyboard-access check that
    /// rides on it stays "denied" for the rest of this process (measured
    /// 2026-12-21: denied until relaunch, granted straight after). So once
    /// the switch is on, restart glance so face unlock works without the
    /// user having to quit and reopen it.
    private static func relaunchOnceGranted() {
        waitTask?.cancel()
        waitTask = Task { @MainActor in
            let deadline = ContinuousClock.now + grantWaitLimit
            while ContinuousClock.now < deadline, !Task.isCancelled {
                if isAccessibilityGranted {
                    log.info("repair: Accessibility granted, relaunching")
                    relaunch()
                    return
                }
                try? await Task.sleep(for: grantPoll)
            }
            log.info("repair: gave up waiting for Accessibility")
        }
    }

    /// Reopens glance only after this process has exited, so two copies
    /// never run side by side (two menu bar icons, two lock monitors).
    private static func relaunch() {
        let pid = ProcessInfo.processInfo.processIdentifier
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/bin/sh")
        // Paths are passed as arguments ($0, $1), never spliced into the script.
        process.arguments = [
            "-c", "while /bin/kill -0 \"$0\" 2>/dev/null; do /bin/sleep 0.2; done; /usr/bin/open \"$1\"",
            String(pid), Bundle.main.bundlePath,
        ]
        do {
            try process.run()
            NSApp.terminate(nil)
        } catch {
            log.error("relaunch failed: \(error.localizedDescription, privacy: .public)")
        }
    }

    private static func reset(_ service: Service, bundleID: String) {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: tccutilPath)
        process.arguments = ["reset", service.rawValue, bundleID]
        let output = Pipe()
        process.standardOutput = output
        process.standardError = output
        do {
            try process.run()
            process.waitUntilExit()
            let text = String(data: output.fileHandleForReading.readDataToEndOfFile(), encoding: .utf8) ?? ""
            log.info("reset \(service.rawValue, privacy: .public): status=\(process.terminationStatus) \(text.trimmingCharacters(in: .whitespacesAndNewlines), privacy: .public)")
        } catch {
            log.error("reset \(service.rawValue, privacy: .public) failed: \(error.localizedDescription, privacy: .public)")
        }
    }

    private static func openPrivacyPane(_ pane: String) {
        guard let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?\(pane)") else { return }
        NSWorkspace.shared.open(url)
    }
}
