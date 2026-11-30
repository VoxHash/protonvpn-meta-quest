# Upstream notes: `IsTvCheck` Quest carve-out

This project patches ProtonVPN [`IsTvCheck`](https://github.com/ProtonVPN/android-app) so Meta Quest / Horizon OS uses the **phone email/password (and SSO) UI**, not TV / QR. Use this page when filing or reviewing an upstream ProtonVPN contribution.

## Problem on Horizon OS

| Horizon fact | Stock Proton VPN Android | Quest packaging |
| --- | --- | --- |
| No usable TV mirror for QR | May treat Quest as TV → `TvMainActivity` / `TvQrLoginActivity` | Force phone `MainActivity` |
| Activity-alias + disabled `MainActivity` rejected | Official APK launch path fails | Enable/export real `MainActivity` |
| Sticky TV prefs | Can latch TV mode after a Leanback launch | Clear sticky TV flags on Quest |
| Boot / Always-on | TV-only `tvAutoConnectOnBoot` gate | Quest forces boot auto-connect + preferred reconnect |

Detection (this repo): manufacturer/brand Oculus, model containing `Quest`, device codes `monterey` / `hollywood` / `seacliff` / `eureka` / `panther`, or features `oculus.hardware.standalone_vr` / `oculus.software.handtracking`. Same idea as Proton Pass on Quest.

## What to upstream (good ProtonVPN PR candidates)

Keep the PR **small** and UI-focused:

1. **`IsTvCheck`**: if Meta Quest / Horizon is detected, return **false** for TV UI (and do not sticky-latch TV prefs).
2. **Optional**: public `isMetaQuest()` (or shared “standalone VR / Horizon” helper) so other modules can special-case without duplicating detection.
3. **Tests**: unit tests for Quest device codes + feature flags; assert TV QR path is not selected.
4. **Docs/comment**: one short comment that Quest has no practical QR/TV login without mirroring — same rationale as Pass.

Do **not** bundle packaging-only changes into that PR (see below).

## What to keep patched here (not for core ProtonVPN)

Leave in `patches/` / this packaging repo:

| Keep local | Why |
| --- | --- |
| `applicationIdSuffix` `.quest` / flavor `productionVanillaQuest` | Distribution id (`ch.protonvpn.android.quest`); Pass-style packaging |
| `com.oculus.supportedDevices` + exported `MainActivity` enablement | Horizon launcher / library metadata |
| Landscape / `adjustResize` on auth activities | Quest keyboard ergonomics |
| Boot receiver `USER_UNLOCKED` + Quest reconnect in `MainActivity` / `ProtonApplication` | CE unlock races Always-on on Horizon |
| Forcing `tvAutoConnectOnBoot` + hardening scripts (`configure-quest-hardening.sh`, Always-on lockdown e2e) | Ops / kill-switch workflow for sideload |
| Companion launcher `dev.voxhash.protonvpn.quest` | This project’s library entry |
| GPL packaging docs, NOTICE, release APKs | VoxHash distribution, not Proton’s product |

## Suggested upstream PR shape

1. Fork [ProtonVPN/android-app](https://github.com/ProtonVPN/android-app); minimal commit: `IsTvCheck` Quest → phone UI (+ tests).
2. Reference this repo’s `patches/0001-meta-quest-phone-email-auth.patch` (`IsTvCheck.kt` hunks) as prior art — **do not** ask Proton to take the whole patch file.
3. Call out Pass’s Quest approach as the product precedent (email UI on Horizon).
4. After merge: shrink this repo’s patch to packaging-only deltas and note the upstream commit in `CHANGELOG.md`.

## Opsec / hygiene

- License stays **GPL-3.0-or-later** (derivative of Proton VPN Android). See `LICENSE`, `NOTICE`.
- Upstream PR must not include unsigned mystery APKs or LFS media.
- Trademarks: this packaging is **not affiliated** with Proton AG or Meta; do not present a packaging fork as official Proton VPN.

## Related

- Patch: [`patches/0001-meta-quest-phone-email-auth.patch`](../patches/0001-meta-quest-phone-email-auth.patch)
- Architecture: [architecture.md](architecture.md)
- Contributing: [../CONTRIBUTING.md](../CONTRIBUTING.md)
