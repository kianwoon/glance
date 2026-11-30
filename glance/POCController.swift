//
//  POCController.swift
//  glance
//
//  Orchestration for credential storage: wires SecureCredentialManager to
//  KeystrokeInjector and exposes session/password status for Settings.
//

import Foundation
import Observation
import os

@Observable
@MainActor
final class POCController {
    /// Traces the injection handshake, otherwise silent. Read with
    /// `log stream --predicate 'subsystem == "com.jonathan.glance"'`.
    private nonisolated static let log = Logger(subsystem: "com.jonathan.glance", category: "unlock")

    var accessibilityGranted: Bool = KeystrokeInjector.isAccessibilityTrusted()

    var hasStoredPassword: Bool = SecureCredentialManager.hasStoredPassword()
    var isSessionUnlocked: Bool = SecureCredentialManager.isSessionUnlocked
    var sessionError: String? = nil

    /// Bound to the setup SecureField. Cleared immediately after a successful save.
    var passwordInput: String = ""

    var statusMessage: String = "Idle"

    func refreshAccessibilityStatus() {
        accessibilityGranted = KeystrokeInjector.isAccessibilityTrusted()
    }

    func requestAccessibility() {
        KeystrokeInjector.promptForAccessibility()
    }

    func refreshCredentialStatus() {
        hasStoredPassword = SecureCredentialManager.hasStoredPassword()
        isSessionUnlocked = SecureCredentialManager.isSessionUnlocked
    }

    // MARK: - Session

    /// Must succeed before `savePassword()` or `injectStoredPassword()` will do anything.
    func unlockSession(requirePresence: Bool = true) async {
        sessionError = nil
        do {
            try await Task.detached(priority: .userInitiated) {
                try SecureCredentialManager.unlockSession(
                    reason: "Authenticate to set up or use glance",
                    requirePresence: requirePresence
                )
            }.value
            isSessionUnlocked = true
        } catch {
            isSessionUnlocked = false
            sessionError = error.localizedDescription
        }
    }

    /// Launch-time unlock: loads the session key without a Touch ID prompt
    /// when Glance is already set up (something is encrypted under the
    /// session key), so face unlock works straight after a restart. On a
    /// fresh install onboarding owns the first unlock, so nothing runs here.
    func unlockSessionIfSetUp() async {
        guard SecureCredentialManager.hasSessionEncryptedData else { return }
        await unlockSession(requirePresence: false)
    }

    func lockSession() {
        SecureCredentialManager.lockSession()
        isSessionUnlocked = false
    }

    // MARK: - Setup flow

    /// Encrypts and stores `passwordInput`. Requires the session to already
    /// be unlocked (Touch ID happens in `unlockSession()`, not here).
    func savePassword() async {
        guard !passwordInput.isEmpty else {
            statusMessage = "Enter a password first."
            return
        }
        let plaintext = passwordInput
        passwordInput = ""

        do {
            try await Task.detached(priority: .userInitiated) {
                guard var bytes = plaintext.data(using: .utf8) else {
                    throw SecureCredentialError.emptyPassword
                }
                defer { bytes.resetBytes(in: 0..<bytes.count) }
                try SecureCredentialManager.savePassword(bytes)
            }.value
            statusMessage = "Password saved and encrypted."
            hasStoredPassword = true
        } catch {
            statusMessage = "Save failed: \(error.localizedDescription)"
        }
    }

    // MARK: - Injection

    /// Reads + decrypts + injects the stored password, zeroing the plaintext
    /// buffer before returning. When `requireAuthoritativeLock` is true (the
    /// auto-trigger path), refuses to inject unless the CGSession dictionary
    /// confirms the screen is actually locked. Returns true only if every
    /// keystroke (including Return) was actually posted.
    @discardableResult
    func injectStoredPassword(requireAuthoritativeLock: Bool = false) async -> Bool {
        Self.log.info("injectStoredPassword entry requireAuthoritativeLock=\(requireAuthoritativeLock, privacy: .public)")

        let axTrusted = KeystrokeInjector.isAccessibilityTrusted()
        guard axTrusted else {
            Self.log.error("guard FAILED: accessibility not trusted (AXIsProcessTrusted=false)")
            statusMessage = "Accessibility not granted — open System Settings and enable glance."
            return false
        }
        Self.log.info("guard OK: accessibility trusted")

        let sessionUnlocked = SecureCredentialManager.isSessionUnlocked
        guard sessionUnlocked else {
            Self.log.error("guard FAILED: session locked (isSessionUnlocked=false)")
            statusMessage = "Session locked — authenticate with Touch ID first."
            return false
        }
        Self.log.info("guard OK: isSessionUnlocked=true")

        if requireAuthoritativeLock {
            let actuallyLocked = LockMonitor.isScreenActuallyLocked()
            guard actuallyLocked else {
                Self.log.error("guard FAILED: requireAuthoritativeLock=true but isScreenActuallyLocked=false")
                statusMessage = "Skipped: CGSession reports screen is not actually locked."
                return false
            }
            Self.log.info("guard OK: isScreenActuallyLocked=true")
        }

        statusMessage = "Injecting…"
        do {
            try await Task.detached(priority: .userInitiated) {
                var bytes = try SecureCredentialManager.readPassword()
                defer { bytes.resetBytes(in: 0..<bytes.count) }
                Self.log.info("readPassword OK; calling typeAndReturn")
                try KeystrokeInjector.typeAndReturn(bytes) {
                    requireAuthoritativeLock ? LockMonitor.isScreenActuallyLocked() : true
                }
            }.value
            Self.log.info("success: typed password + Return")
            statusMessage = "Injected stored password + Return at \(Date().formatted(date: .omitted, time: .standard))"
            return true
        } catch {
            Self.log.error("injection FAILED: \(error.localizedDescription, privacy: .public)")
            statusMessage = "Injection failed: \(error.localizedDescription)"
            return false
        }
    }
}
