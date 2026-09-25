//
//  SecureCredentialManager.swift
//  glance
//
//  Two-tier password storage on top of KeychainManager:
//    1. Session key (256-bit AES) — device-local ungated Keychain item. Read
//       silently at app launch; legacy user-presence items migrate after an
//       authenticated unlock.
//    2. Encrypted password blob (AES-GCM) — Keychain item, no biometric gate.
//       Meaningless without the session key, so it's safe to read at any
//       time — including from the lock screen, where a Touch ID prompt
//       can't run because there's no app UI to host it.
//
//  Ungated session keys unlock silently; legacy keys retain the existing
//  presence-gated prompt until migration succeeds.
//

import Foundation
import CryptoKit
import LocalAuthentication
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

    /// Attempts to install an existing session key in memory without any user
    /// prompt. Returns false when no encrypted data exists (onboarding owns
    /// the first mint) or when the key cannot be read silently. Blocking; call
    /// from a background task.
    nonisolated static func unlockSessionSilently() -> Bool {
        guard hasSessionEncryptedData else { return false }
        if cachedKey() != nil { return true }

        do {
            let data = try KeychainManager.read(account: sessionKeyAccount, allowUI: false)
            setCachedKey(SymmetricKey(data: data))
            return true
        } catch {
            Self.log.info("silent session unlock failed: \(error.localizedDescription, privacy: .public)")
            return false
        }
    }

    /// Installs an existing ungated session key silently. Legacy
    /// user-presence items still use the existing prompt path, then migrate to
    /// ungated storage. On a genuine first run, mints an ungated key and reads
    /// it back silently. Blocking; call from a background task.
    nonisolated static func unlockSession(reason: String) throws {
        if cachedKey() != nil { return }

        // The existence check prevents a silent ACL rejection from being
        // mistaken for a missing key and minting over data encrypted under it.
        if KeychainManager.exists(account: sessionKeyAccount) {
            do {
                let data = try KeychainManager.read(account: sessionKeyAccount, allowUI: false)
                setCachedKey(SymmetricKey(data: data))
                return
            } catch {
                guard isInteractionRequired(error) else { throw error }

                let context = LAContext()
                context.localizedReason = reason
                let data = try KeychainManager.read(account: sessionKeyAccount, context: context)
                setCachedKey(SymmetricKey(data: data))
                migrateLegacySessionKey(data)
                return
            }
        }

        guard !hasSessionEncryptedData else {
            throw SecureCredentialError.sessionKeyUnavailable
        }

        let key = SymmetricKey(size: .bits256)
        try KeychainManager.saveUngated(
            account: sessionKeyAccount,
            data: key.withUnsafeBytes { Data($0) }
        )
        let data = try KeychainManager.read(account: sessionKeyAccount)
        setCachedKey(SymmetricKey(data: data))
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

    nonisolated private static func migrateLegacySessionKey(_ data: Data) {
        do {
            try KeychainManager.delete(account: sessionKeyAccount)
            try KeychainManager.saveUngated(account: sessionKeyAccount, data: data)
        } catch {
            Self.log.error("failed to migrate session key to ungated storage: \(error.localizedDescription, privacy: .public)")
            do {
                let access = try KeychainManager.makeUserPresenceAccessControl()
                try KeychainManager.save(
                    account: sessionKeyAccount,
                    data: data,
                    accessControl: access
                )
                Self.log.error("restored presence-gated session key after migration failure")
            } catch {
                Self.log.error("failed to restore presence-gated session key: \(error.localizedDescription, privacy: .public)")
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
    }

    /// Decrypts and returns the stored password. Requires an unlocked
    /// session (no separate Touch ID prompt here — the blob itself isn't
    /// gated, only the session key was, at unlock time).
    ///
    /// Returns raw bytes — the caller MUST zero them via `.resetBytes(in:)`
    /// after use. Blocking; call from a background task.
    nonisolated static func readPassword() throws -> Data {
        guard cachedKey() != nil else { throw SecureCredentialError.sessionLocked }
        let ciphertext = try KeychainManager.read(account: passwordBlobAccount)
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
