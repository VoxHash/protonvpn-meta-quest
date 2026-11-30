# Roadmap

Unofficial Meta Quest packaging for Proton VPN Android (GPL). Keep milestones small, shippable, and contributor-useful — no store-scale bloat.

## Done

- Phone / email login path on Quest 3 (Pass-style)
- Horizon `MainActivity` launcher enablement + `com.oculus.supportedDevices`
- Quest companion launcher + e2e asserting email UI (not QR)
- Reboot auto-connect to preferred/quick-connect (`AutoConnectBootReceiver` + Always-on)
- Real kill switch via Always-on VPN lockdown (UID filtering + blocked outbound TCP)
- Documentation kit (README, docs/, issue & PR templates, SECURITY/SUPPORT)
- Quest product flavor / `applicationIdSuffix` `.quest` (`ch.protonvpn.android.quest`, Pass-style) + script/launcher updates
- Companion launcher prefers `.quest` package; clearer missing-app message
- CI script job checks auth + flavor patches (`tests/test_scripts.sh`)
- Writable Android SDK resolver (`scripts/resolve-android-sdk.sh`) for Gradle / quest-launcher builds
- SSO on Horizon docs — browser handoff / `protonvpn://…/sso/login` deep-link edge cases; email path preferred; PC assist when IdP stalls (`docs/sso-horizon.md`)
- Contributor UX — CONTRIBUTING points at `.github/ISSUE_TEMPLATE/` (Quest device, adb serial, flavor/APK)
- Ops docs — multi-`adb` server / `ANDROID_ADB_SERVER_PORT`, writable SDK resolver, hardening quick-start aligned with README
- Upstream notes — `docs/upstream-istvcheck.md` (what to upstream for `IsTvCheck` vs keep patched); linked from CONTRIBUTING
- Install demo — `docs/install-demo.md` + `docs/assets/install-demo.gif` (Quest 3 CLI/e2e capture: sideload → email UI → hardening); GIF embedded in README Quick start
- CI APK artifacts — optional `quest-apk` job (`workflow_dispatch` + `v*` tags): JDK 17 + SDK/NDK assemble `productionVanillaQuestDebug`, upload `ProtonVPN-quest-debug` (14d); Releases remain primary (`docs/ci-apk.md`)

## Next

1. **F-Droid honesty** — note that this is GPL sideload packaging, not an F-Droid listing (unless/until one exists)
2. **Use demo (privacy-safe)** — short GIF of post-login connect / kill-switch **without** account email, usernames, or other personal identifiers (CLI/dumpsys or redacted UI only; Horizon `screencap` often black — same capture style as install-demo). Deferred until a capture path that cannot leak the linked Proton account is locked.
3. **Community link** — Matrix/Discord only when a real channel exists (no placeholder invite)

## Out of scope (for now)

- Play Store / App Lab distribution
- Closed-source or non-GPL VPN cores
- Full upstream product ownership (this stays a packaging + Quest patch project)
