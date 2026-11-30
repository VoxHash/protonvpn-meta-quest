# Contributing

1. Keep Quest packaging focused: install scripts, launcher, patches, docs.
2. Do not commit ProtonVPN LFS media or unsigned mystery APKs.
3. Any change that copies or modifies ProtonVPN Android sources must remain GPL-3.0-or-later.
4. Run `./scripts/e2e-quest.sh` against a real Quest when touching launch/install paths; for hardening changes also run `e2e-kill-switch.sh` / `e2e-boot-autoconnect.sh`.
5. Conventional commits: `feat`, `fix`, `docs`, `chore`, `test`.
6. File bugs / features / docs gaps with the GitHub issue templates under `.github/ISSUE_TEMPLATE/` (include Quest model, `adb devices -l` serial, flavor/APK path, and relevant logcat when possible).
7. Upstream ProtonVPN: see [docs/upstream-istvcheck.md](docs/upstream-istvcheck.md) for what belongs in an `IsTvCheck` Quest carve-out PR vs what stays in this packaging repo’s patches.

By contributing you agree your patch is licensed under GPL-3.0-or-later.
