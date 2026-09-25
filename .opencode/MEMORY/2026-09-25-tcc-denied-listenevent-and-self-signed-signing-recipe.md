# TCC-denied ListenEvent + self-signed signing recipe (unsigned local macOS builds)

Date: 2026-09-25 · Area: SpaceKeyMonitor / build+sign pipeline · Cost: ~4 debug rounds

## Pattern 1 — stale TCC identities block Input Monitoring forever
Every rebuild with a different code identity (unsigned/ad-hoc → cdhash DR) creates a
new TCC identity; System Settings accumulates stale rows. An explicit DENIED record
for `kTCCServiceListenEvent` suppresses ALL future prompts: `IOHIDCheckAccess` keeps
returning denied (raw 1) even when the pane looks ON — pane toggles hit stale rows,
not the running binary's identity. Diagnose via app-side log lines
(`checkAccess -> <state> (raw N)`) + tccd log; zero grant records for the identity.

## Fix
1. `sudo tccutil reset InputMonitoring <bundle-id>` (WITHOUT sudo it fails silently:
   "Failed to reset ..." — ListenEvent lives in the system TCC store). GUI equivalent:
   remove EVERY stale app row in the pane, re-add, toggle ON.
2. Then trigger a fresh `IOHIDRequestAccess` (in-app request button) or the pane re-add
   — once the denial is cleared, the prompt registers a grant against the CURRENT csreq.
Acceptance: `checkAccess -> granted (raw 0)`; HID listener opens (`open: result=0x0`).

## Pattern 2 — signing recipe that makes TCC grants survive rebuilds (no Apple account)
xcodebuild manual signing with a self-signed cert dead-ends: "conflicting provisioning
settings" → then "requires a provisioning profile" (keychain-access-groups entitlement
forces profile validation). Dead path — do not fight it.

## Fix
Build unsigned (`CODE_SIGNING_ALLOWED=NO`), then post-sign:
`codesign --force --deep --timestamp=none --sign <SelfSignedCert> <app>`
The DR becomes cert-anchored (`identifier "<bundle-id>" and certificate leaf = H"..."`
instead of `cdhash H"..."`), so TCC grants keyed to it SURVIVE every rebuild.
Create the cert: openssl x509 (CN=<name>, extendedKeyUsage=codeSigning) → import to
login keychain with `-T /usr/bin/codesign` → `security add-trusted-cert -p codeSign`.

## Acceptance gate (end-to-end)
- `codesign -dv -r-` shows certificate-leaf DR, not cdhash.
- After rebuild+reinstall: no re-grant needed; permissions intact.
- Full chain verified: lock → auto-scan → `scanOutcome: matched` → inject → screenUnlocked.
