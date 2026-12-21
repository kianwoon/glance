//
//  ScreenLocker.swift
//  glance
//
//  Locks the screen the way the menu-bar Lock Screen item does.
//
//  macOS has no public "lock now" API. The menu item (and Ctrl-Cmd-Q) calls
//  `SACLockScreenImmediate` in the private login.framework; most menu-bar
//  lock utilities do the same. It's looked up at runtime, never linked, so
//  a macOS release that drops it degrades to the fallback instead of
//  failing to launch. Checked 2026-12-21 on macOS 27.4: the symbol resolves.
//
//  Fallback: sleeping the display (`pmset displaysleepnow`). That locks
//  only when "Require password after the display is turned off" is set to
//  immediately.
//

import Foundation
import os

enum ScreenLocker {
    private static let loginFrameworkPath = "/System/Library/PrivateFrameworks/login.framework/Versions/Current/login"
    private static let lockSymbol = "SACLockScreenImmediate"
    private static let pmsetPath = "/usr/bin/pmset"
    private static let displaySleepArgument = "displaysleepnow"

    private typealias LockFunction = @convention(c) () -> Int32

    /// Locks now. Returns which route was used, for the log.
    @discardableResult
    static func lockNow() -> String {
        if let handle = dlopen(loginFrameworkPath, RTLD_LAZY),
           let symbol = dlsym(handle, lockSymbol) {
            let lock = unsafeBitCast(symbol, to: LockFunction.self)
            let status = lock()
            AwayLockLog.logger.info("lockNow: \(lockSymbol, privacy: .public) status=\(status)")
            if status == 0 { return lockSymbol }
        } else {
            AwayLockLog.logger.error("lockNow: \(lockSymbol, privacy: .public) unavailable, falling back to display sleep")
        }
        return sleepDisplay()
    }

    /// Sleeps the display — locks when the password is required immediately.
    @discardableResult
    static func sleepDisplay() -> String {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: pmsetPath)
        process.arguments = [displaySleepArgument]
        do {
            try process.run()
            process.waitUntilExit()
            AwayLockLog.logger.info("lockNow: display sleep exit=\(process.terminationStatus)")
        } catch {
            AwayLockLog.logger.error("lockNow: display sleep failed: \(error.localizedDescription, privacy: .public)")
        }
        return displaySleepArgument
    }
}

/// One log category for the whole feature, under the app's own subsystem.
enum AwayLockLog {
    static let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "", category: "awaylock")
}
