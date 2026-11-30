//
//  SecureCredentialManager.swift
//  glance
//
//  Two-tier password storage on top of KeychainManager:
//    1. Session key (256-bit AES) — device-local Keychain item. At app
//       launch it is loaded silently (no prompt) so face unlock works right
//       after a restart; every other unlock (after an auto-lock, from the
//       menu or Settings) proves presence with Touch ID or the device
//       password first. Cached in memory until the session is locked
//       (manually, by SessionAutoLocker, or by quitting the app).
//    2. Encrypted password blob (AES-GCM) — Keychain item, no biometric gate.
//       Meaningless without the session key, so it's safe to read at any
//       time — including from the lock screen, where a Touch ID prompt
//       can't run because there's no app UI to host it.
//

import Foundation
import CryptoKit
import LocalAuthentication
import os
import OSLog

enum SecureCredentialError: LocalizedError {
    case emptyPassword
    case sessionLocked
    case encryptionFailed
    case decryptionFailed
    case sessionKeyUnavailable

    var errorDescription: String? {
        switch self {
        case .emptyPassword:
            return "Password cannot be empty."
        case .sessionLocked:
            return "Session is locked. Authenticate with Touch ID before storing or using the password."
        case .encryptionFailed:
            return "Encryption failed."
        case .decryptionFailed:
            return "Decryption failed. The stored credential may be corrupted."
        case .sessionKeyUnavailable:
            return "The session key is missing, but encrypted data still exists that only it could read. Nothing has been deleted. Remove the stored password on the Password tab to clear both and start fresh."
        }
    }
}

extension Notification.Name {
    /// Fires whenever the cached session key actually changes — unlocked,
    /// locked, or wiped by `deletePassword()`. Anything encrypted under that
    /// key (today: `FaceEnrollmentStore`) observes this instead of being
    /// told to reload by whichever call site happened to trigger the
    /// change. That's the fix for a real bug: unlocking via the sidebar's
    /// session indicator forgot to reload the face store, so face unlock
    /// silently kept using stale (empty, pre-unlock) data until some other
    /// page's own `.onAppear` happened to refresh it. A notification from
    /// the single place the key actually changes can't be forgotten the
    /// same way a per-caller reload call can — every future unlock/lock
    /// path, wherever it lives, gets this for free.
    static let secureCredentialSessionDidChange = Notification.Name("SecureCredentialManager.sessionDidChange")
}

enum SecureCredentialManager {
    /// Traces session-key lifecycle, otherwise silent. Read with
    /// `log stream --predicate 'subsystem == "com.jonathan.glance"'`.
    nonisolated private static let log = Logger(subsystem: "com.jonathan.glance", category: "unlock")

    nonisolated private static let sessionKeyAccount = "sessionKey"
    nonisolated private static let passwordBlobAccount = "encryptedPassword"

    // MARK: - Session state (thread-safe via NSLock)

    nonisolated private static let sessionLock = NSLock()
    nonisolated(unsafe) private static var _cachedKey: SymmetricKey?
    /// When the session was last unlocked or actually *used* (a successful
    /// `readPassword`). `SessionAutoLocker` compares this against the user's
    /// chosen idle limit — "inactivity" means neither of those has happened
    /// recently, not merely that time has passed since unlock. Guarded by
    /// `sessionLock` alongside the key it describes, so the two can never be
    /// observed out of step with each other.
    nonisolated(unsafe) private static var _lastActivityAt: Date?
    /// The encrypted password blob, read from the Keychain while the user is
    /// present (session unlock) and kept for the lock-screen path. Guarded by
    /// `sessionLock` and cleared with the key. Needed because a self-signed
    /// build's Keychain access is tied to its cdhash: the first read after
    /// every rebuild raises an "allow access" dialog, which cannot be shown
    /// on the lock screen and blocks the read until the Mac is unlocked by
    /// hand. Only ciphertext is cached — it is useless without the key.
    nonisolated(unsafe) private static var _cachedPasswordBlob: Data?

    nonisolated static var isSessionUnlocked: Bool {
        sessionLock.lock(); defer { sessionLock.unlock() }
        return _cachedKey != nil
    }

    /// `nil` whenever the session is locked — there is no activity to age.
    nonisolated static var lastActivityAt: Date? {
        sessionLock.lock(); defer { sessionLock.unlock() }
        return _lastActivityAt
    }

    nonisolated private static func cachedKey() -> SymmetricKey? {
        sessionLock.lock(); defer { sessionLock.unlock() }
        return _cachedKey
    }

    nonisolated private static func setCachedKey(_ key: SymmetricKey?) {
        sessionLock.lock()
        let changed = (key != nil) != (_cachedKey != nil)
        _cachedKey = key
        _lastActivityAt = key == nil ? nil : Date()
        if key == nil { _cachedPasswordBlob = nil }
        sessionLock.unlock()
        // Posted after releasing the lock — observers may call straight
        // back into `isSessionUnlocked` (which re-acquires it), and this
        // can run on a background thread (`unlockSession` is documented as
        // blocking, called from `Task.detached`), so a self-deadlock is a
        // real risk otherwise, not a theoretical one. Guarded on an actual
        // locked/unlocked transition so a redundant call (none of today's
        // call sites make one, but nothing enforces that) can't fire a
        // spurious reload storm.
        guard changed else { return }
        Self.log.info("session key \(key == nil ? "CLEARED (locked)" : "installed (unlocked)", privacy: .public)")
        NotificationCenter.default.post(name: .secureCredentialSessionDidChange, object: nil)
    }

    /// Resets the idle countdown. Called on each successful use of the
    /// stored password, so a session in active use never auto-locks.
    nonisolated private static func recordActivity() {
        sessionLock.lock()
        if _cachedKey != nil { _lastActivityAt = Date() }
        sessionLock.unlock()
    }

    // MARK: - Generic session-key crypto (shared seam for anything encrypted
    // under the session key — passwords here, face embeddings in
    // SecureFaceStore. Requires an unlocked session; does not touch Keychain.)

    nonisolated static func encrypt(_ plaintext: Data) throws -> Data {
        guard let key = cachedKey() else { throw SecureCredentialError.sessionLocked }
        do {
            let sealed = try AES.GCM.seal(plaintext, using: key)
            guard let combined = sealed.combined else { throw SecureCredentialError.encryptionFailed }
            return combined
        } catch {
            throw SecureCredentialError.encryptionFailed
        }
    }

    nonisolated static func decrypt(_ ciphertext: Data) throws -> Data {
        guard let key = cachedKey() else { throw SecureCredentialError.sessionLocked }
        do {
            let sealed = try AES.GCM.SealedBox(combined: ciphertext)
            return try AES.GCM.open(sealed, using: key)
        } catch {
            throw SecureCredentialError.decryptionFailed
        }
    }

    // MARK: - Public API

    nonisolated static func hasStoredPassword() -> Bool {
        KeychainManager.exists(account: passwordBlobAccount)
    }

    /// Installs the session key in memory. With `requirePresence` (the
    /// default, used by every user-initiated unlock) the user proves
    /// presence first (Touch ID or device password). Only the launch path
    /// passes `false`: a key readable without UI is then installed silently.
    /// A key the Keychain itself gates (signed builds) can't be read without
    /// UI, so launch still prompts there. On a genuine first run, mints a
    /// key — nothing is protected by it yet, so that path needs no prompt.
    /// Blocking (it may wait on a prompt); call from a background task.
    nonisolated static func unlockSession(reason: String, requirePresence: Bool = true) throws {
        try installSessionKey(reason: reason, requirePresence: requirePresence)
        primePasswordBlobCache()
    }

    /// Reads the encrypted password blob now, while the user is at the Mac,
    /// so any Keychain access dialog appears where it can be answered. A
    /// missing item (no password stored yet) or a failure is fine — the
    /// lock-screen path falls back to a direct read.
    nonisolated private static func primePasswordBlobCache() {
        guard let blob = try? KeychainManager.read(account: passwordBlobAccount) else { return }
        sessionLock.lock()
        if _cachedKey != nil { _cachedPasswordBlob = blob }
        sessionLock.unlock()
    }

    nonisolated private static func installSessionKey(reason: String, requirePresence: Bool) throws {
        if cachedKey() != nil { return }

        // The existence check prevents a silent ACL rejection from being
        // mistaken for a missing key and minting over data encrypted under it.
        if KeychainManager.exists(account: sessionKeyAccount) {
            // Probe without UI. Success means the item has no access control
            // (written by an older build) — kept outside the do/catch below on
            // purpose, so a failed or cancelled authentication can never fall
            // through to a read that succeeds without one.
            let ungatedData: Data?
            do {
                ungatedData = try KeychainManager.read(account: sessionKeyAccount, allowUI: false)
            } catch {
                guard isInteractionRequired(error) else { throw error }
                ungatedData = nil
            }

            if let ungatedData {
                // On the legacy login keychain this is the only gate there is:
                // it ignores the item's access control (see
                // `KeychainManager.enforcesAccessControl`), so every unlock
                // ends up here and the user proves presence explicitly —
                // except the launch-time unlock, which skips it by design.
                if requirePresence {
                    try authenticateUser(reason: reason)
                } else {
                    Self.log.info("launch unlock: ungated session key, installing without presence check")
                }
                // A concurrent unlock may have finished while this one was
                // prompting — don't re-gate or reinstall over it.
                if cachedKey() != nil { return }
                setCachedKey(SymmetricKey(data: ungatedData))
                if KeychainManager.enforcesAccessControl {
                    regateSessionKey(ungatedData)
                }
                return
            }

            if !requirePresence {
                Self.log.info("launch unlock: session key is Keychain-gated, falling back to prompt")
            }
            let context = LAContext()
            context.localizedReason = reason
            let data = try KeychainManager.read(account: sessionKeyAccount, context: context)
            setCachedKey(SymmetricKey(data: data))
            return
        }

        guard !hasSessionEncryptedData else {
            throw SecureCredentialError.sessionKeyUnavailable
        }

        // Cached from memory rather than read back: reading a gated item
        // would prompt a second time for a key that was just created.
        let key = SymmetricKey(size: .bits256)
        let keyData = key.withUnsafeBytes { Data($0) }
        if KeychainManager.enforcesAccessControl {
            try KeychainManager.save(
                account: sessionKeyAccount,
                data: keyData,
                accessControl: KeychainManager.makeUserPresenceAccessControl()
            )
        } else {
            // Access control would be stored but not enforced here, so don't
            // pretend; the explicit presence check above gates every unlock.
            try KeychainManager.saveUngated(account: sessionKeyAccount, data: keyData)
        }
        setCachedKey(key)
    }

    /// Blocks until the user passes a Touch ID / device-password check.
    /// Throws `KeychainError.authenticationFailed` on cancel or failure.
    nonisolated private static func authenticateUser(reason: String) throws {
        let context = LAContext()
        let semaphore = DispatchSemaphore(value: 0)
        let outcome = OSAllocatedUnfairLock<Bool>(initialState: false)
        context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason) { success, error in
            if let error {
                Self.log.error("presence check failed: \(error.localizedDescription, privacy: .public)")
            }
            outcome.withLock { $0 = success }
            semaphore.signal()
        }
        semaphore.wait()
        guard outcome.withLock({ $0 }) else { throw KeychainError.authenticationFailed }
    }

    nonisolated private static func isInteractionRequired(_ error: Error) -> Bool {
        guard let keychainError = error as? KeychainError else { return false }
        switch keychainError {
        case .osStatus(errSecInteractionNotAllowed), .authenticationFailed, .itemNotFound:
            return true
        default:
            return false
        }
    }

    /// Replaces an ungated session key (older builds) with a presence-gated
    /// copy of the same bytes. If the gated save fails, the ungated item is
    /// put back — losing the key would make everything encrypted under it
    /// unreadable — and the next unlock tries again.
    nonisolated private static func regateSessionKey(_ data: Data) {
        do {
            try KeychainManager.save(
                account: sessionKeyAccount,
                data: data,
                accessControl: KeychainManager.makeUserPresenceAccessControl()
            )
            Self.log.info("session key re-gated with userPresence")
        } catch {
            Self.log.error("failed to re-gate session key: \(error.localizedDescription, privacy: .public)")
            do {
                try KeychainManager.saveUngated(account: sessionKeyAccount, data: data)
                Self.log.error("restored ungated session key; will retry re-gating on next unlock")
            } catch {
                Self.log.error("failed to restore session key: \(error.localizedDescription, privacy: .public)")
            }
        }
    }

    /// Whether anything on this Mac is currently encrypted under the session
    /// key. Both stores are checked without needing the key itself — a
    /// Keychain attribute query and a file-existence check — so this stays
    /// answerable precisely when the key can't be read.
    nonisolated static var hasSessionEncryptedData: Bool {
        KeychainManager.exists(account: passwordBlobAccount) || SecureFaceStore.exists
    }

    /// Clears the cached session key. Next save/read requires an unlocked
    /// session; legacy keychain items may prompt on the next unlock.
    nonisolated static func lockSession() {
        setCachedKey(nil)
    }

    /// Encrypts and stores `passwordBytes`. Requires an unlocked session —
    /// call `unlockSession(reason:)` first. Blocking; call from a background task.
    nonisolated static func savePassword(_ passwordBytes: Data) throws {
        guard !passwordBytes.isEmpty else { throw SecureCredentialError.emptyPassword }
        let combined = try encrypt(passwordBytes)
        // Confidentiality for the blob comes from the AES-GCM session key, not
        // the keychain ACL, so the ciphertext must be readable at the lock
        // screen (AfterFirstUnlock). The session key item keeps its
        // .userPresence ACL — only the blob is relaxed.
        try KeychainManager.save(
            account: passwordBlobAccount,
            data: combined,
            accessible: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        )
        sessionLock.lock()
        if _cachedKey != nil { _cachedPasswordBlob = combined }
        sessionLock.unlock()
    }

    /// Decrypts and returns the stored password. Requires an unlocked
    /// session (no separate Touch ID prompt here — the blob itself isn't
    /// gated, only the session key was, at unlock time).
    ///
    /// Returns raw bytes — the caller MUST zero them via `.resetBytes(in:)`
    /// after use. Blocking; call from a background task.
    nonisolated static func readPassword() throws -> Data {
        guard cachedKey() != nil else { throw SecureCredentialError.sessionLocked }
        sessionLock.lock()
        let cachedBlob = _cachedPasswordBlob
        sessionLock.unlock()
        let ciphertext = try cachedBlob ?? KeychainManager.read(account: passwordBlobAccount)
        let plaintext = try decrypt(ciphertext)
        // Only on success: a failed read shouldn't extend the idle window.
        recordActivity()
        return plaintext
    }

    /// Deletes both Keychain items and clears the cached session key.
    nonisolated static func deletePassword() throws {
        try KeychainManager.delete(account: passwordBlobAccount)
        try KeychainManager.delete(account: sessionKeyAccount)
        setCachedKey(nil)
    }
}
