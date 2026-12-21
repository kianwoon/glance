//
//  KeychainManager.swift
//  glance
//
//  Thin, password-agnostic wrapper around Keychain Services. Knows nothing
//  about sessions or encryption — just save/read/delete/exists by account,
//  plus a helper for building a Touch-ID access control.
//

import Foundation
import Security
import LocalAuthentication

enum KeychainError: LocalizedError {
    case itemNotFound
    case unexpectedData
    case accessControlFailed(String)
    case authenticationFailed
    case osStatus(OSStatus)

    var errorDescription: String? {
        switch self {
        case .itemNotFound:
            return "Keychain item not found."
        case .unexpectedData:
            return "Keychain item had an unexpected format."
        case .accessControlFailed(let msg):
            return "Couldn't create Keychain access control: \(msg)"
        case .authenticationFailed:
            return "Authentication was cancelled or failed."
        case .osStatus(let status):
            let message = SecCopyErrorMessageString(status, nil) as String? ?? "OSStatus \(status)"
            return "Keychain error: \(message)"
        }
    }
}

enum KeychainManager {
    nonisolated static let service = "com.jonathan.glance"

    /// Adhoc local builds cannot access data-protection keychain items created
    /// under another team's keychain-access-group (read fails -60008/-34018).
    /// Pin ALL operations to the legacy login keychain so orphans are invisible.
    /// Flip to false (and restore keychain-access-groups) for Developer ID builds.
    nonisolated static let usesLegacyStoreOnly = true

    /// Whether a `SecAccessControl` (e.g. `.userPresence`) on an item is
    /// actually enforced on read. The legacy login keychain stores it but
    /// does not enforce it: probed 2026-11-27 on an ad-hoc build, a
    /// `.userPresence` item added with status 0 and a read with
    /// `kSecUseAuthenticationUIFail` still returned it (status 0). Only the
    /// data-protection keychain (signed builds with keychain-access-groups)
    /// enforces it, so callers must gate with an explicit LAContext check
    /// when this is false.
    nonisolated static var enforcesAccessControl: Bool { !usesLegacyStoreOnly }

    /// Attributes-only existence check — never prompts, even for access-controlled items.
    /// Returns `true` only on a real match (`errSecSuccess`); an unavailable
    /// keychain (`errSecInteractionNotAllowed`, etc.) reports `false` rather
    /// than masquerading as an existing item.
    ///
    /// When `usesLegacyStoreOnly` is true the query is pinned to the legacy
    /// login keychain, so orphaned data-protection items (created by a
    /// Developer-ID build under another team's access group) are invisible and
    /// cannot report a phantom `true`.
    nonisolated static func exists(account: String) -> Bool {
        var query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        if usesLegacyStoreOnly {
            query[kSecUseDataProtectionKeychain as String] = false
        }
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        if status == errSecMissingEntitlement { return false }
        return status == errSecSuccess
    }

    /// Reads the raw data stored for `account`. If the item has an access
    /// control (e.g. Touch ID), pass an `LAContext` to authorize the read —
    /// the OS presents the prompt during this call. Set `allowUI` to false for
    /// a silent read: an access-controlled item then fails with
    /// `errSecInteractionNotAllowed` instead of presenting UI.
    ///
    /// If the query hits an orphaned data-protection item under another team's
    /// access group, `SecItemCopyMatching` fails with `errSecMissingEntitlement`
    /// (-34018) for an ad-hoc/unsigned build. When `usesLegacyStoreOnly` is
    /// true the query is pinned to the legacy login keychain up front (orphans
    /// are invisible); otherwise we retry once against the explicit legacy
    /// login keychain (`kSecUseDataProtectionKeychain == false`).
    nonisolated static func read(
        account: String,
        context: LAContext? = nil,
        allowUI: Bool = true
    ) throws -> Data {
        var query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        if usesLegacyStoreOnly {
            query[kSecUseDataProtectionKeychain as String] = false
        }
        if let context {
            query[kSecUseAuthenticationContext as String] = context
        }
        if !allowUI {
            query[kSecUseAuthenticationUI as String] = kSecUseAuthenticationUIFail
        }
        var item: CFTypeRef?
        var status = SecItemCopyMatching(query as CFDictionary, &item)
        if status == errSecMissingEntitlement, !usesLegacyStoreOnly {
            // Ad-hoc build cannot see the DP-keychain item — retry on the
            // legacy login keychain.
            query[kSecUseDataProtectionKeychain as String] = false
            item = nil
            status = SecItemCopyMatching(query as CFDictionary, &item)
        }
        switch status {
        case errSecSuccess:
            guard let data = item as? Data else { throw KeychainError.unexpectedData }
            return data
        case errSecItemNotFound:
            throw KeychainError.itemNotFound
        case errSecUserCanceled, errSecAuthFailed:
            throw KeychainError.authenticationFailed
        default:
            throw KeychainError.osStatus(status)
        }
    }

    /// Saves a device-local item without access control (no biometric gate).
    /// The session key is `userPresence`-gated; this is only the recovery
    /// fallback used by `SecureCredentialManager.regateSessionKey` when
    /// re-gating fails. It uses `kSecAttrAccessibleWhenUnlockedThisDeviceOnly`.
    nonisolated static func saveUngated(account: String, data: Data) throws {
        try save(
            account: account,
            data: data,
            accessControl: nil,
            accessible: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        )
    }

    /// Saves `data` for `account`, replacing any existing item. Pass
    /// `accessControl` (see `makeUserPresenceAccessControl()`) to gate future
    /// reads behind Touch ID; pass `nil` for an item that's still
    /// device-local but has no biometric gate. `accessible` selects the
    /// keychain accessibility class for the ungated (`accessControl == nil`)
    /// path; it defaults to `kSecAttrAccessibleWhenUnlockedThisDeviceOnly`
    /// but callers that must read at the lock screen (e.g. the encrypted
    /// password blob, whose confidentiality comes from an AES-GCM session
    /// key) can pass `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`.
    ///
    /// In the legacy login keychain an existing item is updated in place
    /// rather than deleted and re-added: deleting needs the item's *owner*
    /// entry, which names the exact build (cdhash) that created it, so a
    /// later build gets `errSecInvalidOwnerEdit` (-25244). Reading and
    /// updating only need the partition list, which accepts any build
    /// signed by the same team. Probed 2026-12-21: a second team-signed
    /// build could read and update (status 0) but not delete (-25244).
    nonisolated static func save(account: String, data: Data, accessControl: SecAccessControl? = nil, accessible: CFString = kSecAttrAccessibleWhenUnlockedThisDeviceOnly) throws {
        if usesLegacyStoreOnly, updateExisting(account: account, data: data, accessControl: accessControl, accessible: accessible) {
            return
        }
        try deleteExisting(account: account)

        var addQuery: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]
        if usesLegacyStoreOnly {
            addQuery[kSecUseDataProtectionKeychain as String] = false
        }
        if let accessControl {
            addQuery[kSecAttrAccessControl as String] = accessControl
        } else {
            addQuery[kSecAttrAccessible as String] = accessible
        }

        var status = SecItemAdd(addQuery as CFDictionary, nil)
        if status == errSecMissingEntitlement, accessControl != nil, !usesLegacyStoreOnly {
            // Unsigned/ad-hoc local builds (CODE_SIGNING_ALLOWED=NO) lack the
            // keychain entitlements needed to create Touch-ID-gated items, so
            // SecItemAdd fails with errSecMissingEntitlement (-34018). Fall back
            // to a device-only item (still device-local, readable only while
            // unlocked) so local dev builds function, at reduced protection.
            // Production signed builds keep the gated path above.
            addQuery.removeValue(forKey: kSecAttrAccessControl as String)
            addQuery[kSecAttrAccessible as String] = accessible
            status = SecItemAdd(addQuery as CFDictionary, nil)
        }
        if status == errSecMissingEntitlement, !usesLegacyStoreOnly {
            // The default store is the data-protection keychain, which an
            // ad-hoc build cannot write to (the item may also be shadowed by an
            // orphaned DP item under another team's access group). Retry once
            // against the explicit legacy login keychain.
            addQuery[kSecUseDataProtectionKeychain as String] = false
            status = SecItemAdd(addQuery as CFDictionary, nil)
        }
        guard status == errSecSuccess else { throw KeychainError.osStatus(status) }
    }

    /// Replaces the data (and protection) of an existing legacy-keychain item.
    /// Returns `false` when it didn't update — no item yet, or the update was
    /// refused — so the caller falls back to delete-and-add, the behaviour
    /// before in-place updates.
    private nonisolated static func updateExisting(
        account: String, data: Data, accessControl: SecAccessControl?, accessible: CFString
    ) -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecUseDataProtectionKeychain as String: false
        ]
        var attributes: [String: Any] = [kSecValueData as String: data]
        if let accessControl {
            attributes[kSecAttrAccessControl as String] = accessControl
        } else {
            attributes[kSecAttrAccessible as String] = accessible
        }
        return SecItemUpdate(query as CFDictionary, attributes as CFDictionary) == errSecSuccess
    }

    /// Deletes any existing item for `account`, matching on class+service+account
    /// ONLY (no accessibility/access-control attributes, so the query matches
    /// regardless of which accessibility class or gating the item was created
    /// with). Deletes against both the data-protection and legacy keychains so a
    /// stale item in either store cannot collide with the subsequent add
    /// (errSecDuplicateItem). Any error other than a plain no-match is surfaced.
    ///
    /// `errSecMissingEntitlement` (-34018) is skipped rather than thrown: an
    /// ad-hoc/unsigned build cannot touch an orphaned data-protection item
    /// created under another team's access group, and there's nothing to clean
    /// up in a store it can't reach.
    ///
    /// When `usesLegacyStoreOnly` is true the query is pinned to the legacy
    /// login keychain (single delete; the DP-flag variant is redundant since
    /// orphans are invisible and unreachable in this mode).
    nonisolated static func deleteExisting(account: String) throws {
        let keychainFlags: [[String: Any]]
        if usesLegacyStoreOnly {
            keychainFlags = [[kSecUseDataProtectionKeychain as String: false]]
        } else {
            keychainFlags = [
                [kSecUseDataProtectionKeychain as String: true],
                [:]
            ]
        }
        for flags in keychainFlags {
            var query: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: service,
                kSecAttrAccount as String: account
            ]
            query.merge(flags) { _, new in new }
            let status = SecItemDelete(query as CFDictionary)
            if status == errSecMissingEntitlement { continue }
            guard status == errSecSuccess || status == errSecItemNotFound else {
                throw KeychainError.osStatus(status)
            }
        }
    }

    nonisolated static func delete(account: String) throws {
        try deleteExisting(account: account)
    }

    /// Access control requiring Touch ID or device password at read time.
    /// `.userPresence` covers both, with no separate no-hardware handling needed.
    nonisolated static func makeUserPresenceAccessControl() throws -> SecAccessControl {
        var accessError: Unmanaged<CFError>?
        guard let access = SecAccessControlCreateWithFlags(
            kCFAllocatorDefault,
            kSecAttrAccessibleWhenUnlockedThisDeviceOnly,
            .userPresence,
            &accessError
        ) else {
            let msg = (accessError?.takeRetainedValue() as Error?)?.localizedDescription ?? "unknown"
            throw KeychainError.accessControlFailed(msg)
        }
        return access
    }
}
