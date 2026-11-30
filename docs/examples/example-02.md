# Example 02 — E2E checklist

```bash
./scripts/e2e-quest.sh
```

After email login (manual), press Connect in the headset and accept VPN permission. Confirm exit IP via a browser in Quest if desired.

Arm and prove kill switch + boot autoconnect:

```bash
./scripts/configure-quest-hardening.sh
./scripts/e2e-kill-switch.sh && ./scripts/e2e-boot-autoconnect.sh
```

Optional real reboot (wear the headset after reboot): `./scripts/e2e-real-reboot.sh`.
