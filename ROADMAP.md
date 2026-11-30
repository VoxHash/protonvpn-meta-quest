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

## Next

1. **Upstream notes** — short CONTRIBUTING/docs blurb for ProtonVPN `IsTvCheck` Quest carve-out (what to upstream vs keep patched)
2. **Install demo** — short GIF or linked video: sideload → email login → `configure-quest-hardening.sh`
3. **F-Droid honesty** — note that this is GPL sideload packaging, not an F-Droid listing (unless/until one exists)
4. **CI APK artifacts** — optional upload of Quest APK when CI can assemble (heavy; needs SDK + JDK 17 cache; local release assets remain the primary download path)
5. **Community link** — Matrix/Discord only when a real channel exists (no placeholder invite)

## Out of scope (for now)

- Play Store / App Lab distribution
- Closed-source or non-GPL VPN cores
- Full upstream product ownership (this stays a packaging + Quest patch project)
- Device-farm e2e in GitHub Actions (no Quest farm access; keep local `e2e-*.sh`)
