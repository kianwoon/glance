//
//  KeystrokeInjector.swift
//  glance
//
//  Synthesizes keystrokes via CGEvent, posted at the HID tap so they reach
//  the lock screen's secure text field.
//

import Foundation
import ApplicationServices
import CoreGraphics
import os

enum KeystrokeError: LocalizedError {
    case accessibilityNotGranted
    case eventCreationFailed
    case aborted

    var errorDescription: String? {
        switch self {
        case .accessibilityNotGranted:
            return "Accessibility permission required. Open System Settings → Privacy & Security → Accessibility and enable glance."
        case .eventCreationFailed:
            return "Couldn't create CGEvent for keystroke."
        case .aborted:
            return "Typing aborted — the screen was no longer locked."
        }
    }
}

enum KeystrokeInjector {
    /// Traces the keystroke handshake, otherwise silent. Read with
    /// `log stream --predicate 'subsystem == "com.jonathan.glance"'`.
    private nonisolated static let log = Logger(subsystem: "com.jonathan.glance", category: "unlock")

    /// Returns true if the app has Accessibility permission (no prompt).
    nonisolated static func isAccessibilityTrusted() -> Bool {
        return AXIsProcessTrusted()
    }

    /// Triggers the system prompt to grant Accessibility (deep links to System Settings).
    @discardableResult
    nonisolated static func promptForAccessibility() -> Bool {
        let promptKey = kAXTrustedCheckOptionPrompt.takeUnretainedValue()
        let options = [promptKey: true] as CFDictionary
        return AXIsProcessTrustedWithOptions(options)
    }

    /// Types the UTF-8 bytes into whatever has keyboard focus, then presses Return.
    ///
    /// Accepts `Data` (bytes) instead of `String` so the caller can hold the plaintext
    /// as a zero-able buffer. Internally we still briefly decode to `String` (Core
    /// Graphics needs Unicode code units), but that `String` exists only within
    /// this function's scope — dropped as soon as we return.
    ///
    /// Blocking; invoke from a background thread/task.
    ///
    /// `shouldContinue` is checked before the field is cleared, before every
    /// character and before Return; if it returns false the typing stops and
    /// `KeystrokeError.aborted` is thrown. Existing field contents are
    /// cleared first (Cmd+A, Delete) so nothing the user already typed is
    /// prepended to the password.
    nonisolated static func typeAndReturn(_ passwordBytes: Data, shouldContinue: () -> Bool) throws {
        Self.log.info("typeAndReturn entry")

        let axTrusted = isAccessibilityTrusted()
        guard axTrusted else {
            Self.log.error("typeAndReturn ABORT: AXIsProcessTrusted=false")
            throw KeystrokeError.accessibilityNotGranted
        }
        Self.log.info("typeAndReturn: AX trust OK")

        guard let text = String(data: passwordBytes, encoding: .utf8) else {
            Self.log.error("typeAndReturn ABORT: bytes not valid UTF-8")
            throw KeystrokeError.eventCreationFailed
        }
        let source = CGEventSource(stateID: .hidSystemState)
        guard shouldContinue() else {
            Self.log.error("typeAndReturn ABORT: shouldContinue=false before clearing field")
            throw KeystrokeError.aborted
        }
        try clearField(source: source)
        Self.log.info("typeAndReturn: posting characters")
        for char in text {
            guard shouldContinue() else {
                Self.log.error("typeAndReturn ABORT: shouldContinue=false mid-typing")
                throw KeystrokeError.aborted
            }
            try postUnicode(String(char), source: source)
        }
        guard shouldContinue() else {
            Self.log.error("typeAndReturn ABORT: shouldContinue=false before Return")
            throw KeystrokeError.aborted
        }
        try postReturn(source: source)
        Self.log.info("typeAndReturn complete: characters + Return posted")
    }

    /// Select-all then Delete, so the field is empty before typing.
    private nonisolated static func clearField(source: CGEventSource?) throws {
        let selectAllKey: CGKeyCode = 0x00
        let deleteKey: CGKeyCode = 0x33
        try postKey(selectAllKey, flags: .maskCommand, source: source)
        try postKey(deleteKey, flags: [], source: source)
    }

    private nonisolated static func postKey(_ key: CGKeyCode, flags: CGEventFlags, source: CGEventSource?) throws {
        guard let keyDown = CGEvent(keyboardEventSource: source, virtualKey: key, keyDown: true),
              let keyUp = CGEvent(keyboardEventSource: source, virtualKey: key, keyDown: false) else {
            throw KeystrokeError.eventCreationFailed
        }
        keyDown.flags = flags
        keyUp.flags = flags
        keyDown.post(tap: .cghidEventTap)
        Thread.sleep(forTimeInterval: 0.012)
        keyUp.post(tap: .cghidEventTap)
        Thread.sleep(forTimeInterval: 0.012)
    }

    /// Per-character Unicode injection — bypasses keyboard layout issues.
    private nonisolated static func postUnicode(_ unicode: String, source: CGEventSource?) throws {
        let utf16 = Array(unicode.utf16)
        guard let keyDown = CGEvent(keyboardEventSource: source, virtualKey: 0, keyDown: true),
              let keyUp = CGEvent(keyboardEventSource: source, virtualKey: 0, keyDown: false) else {
            throw KeystrokeError.eventCreationFailed
        }
        utf16.withUnsafeBufferPointer { buf in
            if let base = buf.baseAddress {
                keyDown.keyboardSetUnicodeString(stringLength: utf16.count, unicodeString: base)
                keyUp.keyboardSetUnicodeString(stringLength: utf16.count, unicodeString: base)
            }
        }
        keyDown.post(tap: .cghidEventTap)
        Thread.sleep(forTimeInterval: 0.012)
        keyUp.post(tap: .cghidEventTap)
        Thread.sleep(forTimeInterval: 0.012)
    }

    /// Physical Return key (virtual key 0x24).
    private nonisolated static func postReturn(source: CGEventSource?) throws {
        let returnKey: CGKeyCode = 0x24
        guard let keyDown = CGEvent(keyboardEventSource: source, virtualKey: returnKey, keyDown: true),
              let keyUp = CGEvent(keyboardEventSource: source, virtualKey: returnKey, keyDown: false) else {
            throw KeystrokeError.eventCreationFailed
        }
        keyDown.post(tap: .cghidEventTap)
        Thread.sleep(forTimeInterval: 0.012)
        keyUp.post(tap: .cghidEventTap)
    }
}
