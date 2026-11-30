# CLI

| Script | Purpose |
| --- | --- |
| `scripts/install-quest.sh` | Build Quest-flavor APK + install + launch email login UI |
| `scripts/launch-quest.sh` | Start phone `MainActivity` (email path) |
| `scripts/e2e-quest.sh` | Device checks + assert email login UI (fails on QR-only) |
| `scripts/quest-enter-password.sh` | ADB-type password into focused field (avoids Horizon keyboard mangling) |
| `scripts/configure-quest-hardening.sh` | Always-on VPN + lockdown kill switch + boot auto-connect |
| `scripts/e2e-kill-switch.sh` | Prove lockdown filtering rules + blocked outbound TCP while VPN down |
| `scripts/e2e-boot-autoconnect.sh` | Prove `AutoConnectBootReceiver` + always-on + preferred reconnect path |
| `scripts/e2e-real-reboot.sh` | Reboot Quest and verify always-on/lockdown + launch after headset unlock |
| `scripts/build-from-source.sh` | Apply Quest patches + `assembleProductionVanillaQuestDebug` |
| `scripts/apply-quest-patch.sh` | Apply auth + Quest product-flavor patches |
| `scripts/proton-pkg.sh` | Resolve `ch.protonvpn.android.quest` (or legacy) package id |
| `scripts/fetch-android-app.sh` | Shallow-fetch ProtonVPN/android-app at `UPSTREAM_PIN` (or `PROTONVPN_ANDROID_APP_REF`) + apply Quest patches |
| `scripts/resolve-android-sdk.sh` | Pick a writable Android SDK (`~/Android/Sdk` over non-writable `/opt/android-sdk`) |
| `scripts/build-quest-launcher.sh` | Build companion library APK |
| `scripts/install-quest-launcher.sh` | Install companion |
| `scripts/download-official-apk.sh` | Download Proton GitHub release APK (TV/QR only) |
| `scripts/verify-apk.sh` | Verify official APK signing certificate |
| `scripts/quest-device.sh` | Resolve Quest ADB serial (prefers USB Quest 3 / `eureka`; always use with `adb -s`) |
| `scripts/render-install-demo.sh` | Rebuild `docs/assets/install-demo.gif` from `docs/assets/install-demo-frames/step*.txt` |
