> **SUPERSEDED 2026-11-27:** do NOT migrate the session key to ungated storage or unlock it silently. The key now requires a Touch ID / device-password check on every session unlock (explicit LAContext check, since the legacy login keychain does not enforce `.userPresence` — see `KeychainManager.enforcesAccessControl`). The `kSecUseAuthenticationUIFail` probe pattern below is still valid.

# Silent keychain reads on ACL-gated items need kSecUseAuthenticationUIFail

Date: 2026-09-25 · Area: KeychainManager.swift / SecureCredentialManager.swift · Cost: 1 review round

## Pattern
`SecItemCopyMatching` on a `SecAccessControl` `.userPresence` item with NO
`kSecUseAuthenticationContext` does NOT fail silently — the default
`kSecUseAuthenticationUI` is **Allow**, so the OS blocks and shows the Touch ID
prompt. Any code path that intends to probe "can I read this without the user?"
must opt into failing.

## Fix
Add `kSecUseAuthenticationUI = kSecUseAuthenticationUIFail` to the query → the
read returns `errSecInteractionNotAllowed` (-25308) with no UI. Surface it as
`read(account:context:allowUI:)` (`allowUI: false` on silent paths only;
prompted reads keep the `LAContext` + default). Map
`.osStatus(errSecInteractionNotAllowed)` to an "interaction required" error so
callers can fall back to a prompted read, then migrate the item to ungated
storage (`deleteExisting` + re-save same bytes) so silence is permanent.

## Acceptance gate
- Launch with a legacy gated item: no prompt appears; session reports locked.
- One manual unlock: single Touch ID prompt, then item re-saved ungated.
- Next launch: silent auto-unlock succeeds, no prompt.

## Project conventions
- Unsigned local dev builds are a supported mode: `xcodebuild ... CODE_SIGNING_ALLOWED=NO build`
  (KeychainManager.swift:159-176 has explicit errSecMissingEntitlement fallbacks
  to ungated items + the legacy login keychain). Debug verification builds use
  this flag; signing profile `com.jonathan.glance` is only needed for signed runs.
