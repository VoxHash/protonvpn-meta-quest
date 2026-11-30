# Getting started

1. Enable Developer Mode on the Meta Quest and connect via USB (or wireless ADB).
2. Ensure `adb devices` lists your Quest 3 (`eureka` / `Quest_3`). Optional: `export QUEST_SERIAL=<serial>`. If USB shows the headset but `adb` does not, set `ANDROID_ADB_SERVER_PORT` (see [configuration](configuration.md)).
3. Install JDK 17 and a **writable** Android SDK; build scripts call `scripts/resolve-android-sdk.sh` (see [configuration](configuration.md)).
4. Run `./scripts/install-quest.sh` then `./scripts/e2e-quest.sh`.
5. In the headset, sign in with Proton **email/password** (Quest virtual keyboard), then Connect.
6. Arm always-on kill switch + boot autoconnect: `./scripts/configure-quest-hardening.sh`, then `./scripts/e2e-kill-switch.sh && ./scripts/e2e-boot-autoconnect.sh`.
