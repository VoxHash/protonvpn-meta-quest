# Quick start

```bash
# Developer Mode on; adb devices lists Quest 3 (eureka). Requires JDK 17 + Android SDK.
./scripts/install-quest.sh
./scripts/e2e-quest.sh
```

In the headset: sign in with Proton **email/password**, Connect, approve VPN permission.

Arm reboot auto-connect + kill switch:

```bash
./scripts/configure-quest-hardening.sh
./scripts/e2e-kill-switch.sh && ./scripts/e2e-boot-autoconnect.sh
```

If `adb devices` shows phones but not the Quest while USB lists it (`lsusb` vendor `2833`), another `adb` server may own the headset — set `ANDROID_ADB_SERVER_PORT` (see [configuration](configuration.md) / [troubleshooting](troubleshooting.md)).
