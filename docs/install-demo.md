# Install demo (Quest 3)

Short visual walkthrough of the intended ops path, captured against the **Meta Quest 3** connected on this workstation (`2G0YC5ZGB6031R` / device `eureka`, package `ch.protonvpn.android.quest`).

![Install demo GIF: detect Quest → sideload → email login → hardening → e2e PASS](assets/install-demo.gif)

## Device note

| Device | Needed for this demo? |
| --- | --- |
| **Quest 3** (connected here) | **Yes — use this.** Same model the e2e artifacts were taken from. |
| Quest 3S / Quest 2 / Pro | Not required for the GIF. Detection already includes `panther` / `hollywood` / `seacliff`; re-run the same scripts on those headsets if you want device-specific proof. |

Horizon panel screencaps are often black via `adb screencap`; this GIF shows the **real CLI + e2e output** from the Quest 3 (including kill-switch `Permission denied` and boot-path PASS).

## Steps shown

1. Detect Quest (`ANDROID_ADB_SERVER_PORT=5055 ./scripts/quest-device.sh` when needed)
2. Sideload — `./scripts/install-quest.sh` → `ch.protonvpn.android.quest`
3. Email login UI — phone `MainActivity` (not QR / TV)
4. `./scripts/configure-quest-hardening.sh` — Always-on + lockdown + boot receiver
5. `./scripts/e2e-kill-switch.sh && ./scripts/e2e-boot-autoconnect.sh` — PASS

## Reproduce

```bash
export ANDROID_ADB_SERVER_PORT=5055   # only if default adb does not list the Quest
./scripts/install-quest.sh
./scripts/e2e-quest.sh
./scripts/configure-quest-hardening.sh
./scripts/e2e-kill-switch.sh && ./scripts/e2e-boot-autoconnect.sh
# optional: regenerate GIF after a fresh capture
./scripts/render-install-demo.sh
```

Full prose: [quick-start.md](quick-start.md), [installation.md](installation.md), [usage.md](usage.md).
