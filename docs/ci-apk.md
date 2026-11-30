# CI Quest APK artifacts

Optional GitHub Actions job that assembles `productionVanillaQuestDebug` and uploads `ProtonVPN-quest-debug.apk`.

**Primary download path remains local builds and [GitHub Releases](https://github.com/VoxHash/protonvpn-meta-quest/releases).** CI artifacts are a convenience for contributors who do not want to run the full Android SDK locally.

## When it runs

| Trigger | Builds Quest APK? |
| --- | --- |
| Push / PR to `main` | No — only the lightweight `scripts` job |
| Actions → **CI** → **Run workflow** (`build_quest_apk=true`) | Yes |
| Push of a `v*` tag | Yes |

Job: `quest-apk` in [`.github/workflows/ci.yml`](../.github/workflows/ci.yml). Retention: **14 days**. Package id: `ch.protonvpn.android.quest` (debug-signed; not Proton’s Play Store key).

## What CI installs

- JDK **17** (Temurin)
- GitHub runner Android SDK (`ANDROID_HOME`, typically `/usr/local/lib/android/sdk`) plus platform **36**, build-tools **35.0.0**, NDK **28.1.13356709**, CMake **3.22.1** (matches ProtonVPN `AndroidConfig`)
- `ninja-build`, `swig` for native paths
- Shallow fetch of [ProtonVPN/android-app](https://github.com/ProtonVPN/android-app) at [`UPSTREAM_PIN`](../UPSTREAM_PIN) via `scripts/fetch-android-app.sh`, then `scripts/build-from-source.sh` (override with `PROTONVPN_ANDROID_APP_REF` when re-rolling patches)

## Download an artifact

1. Open the successful workflow run.
2. **Artifacts** → `ProtonVPN-quest-debug`.
3. Sideload: `./scripts/install-quest.sh path/to/ProtonVPN-quest-debug.apk`

## Notes

- First run is slow (SDK + Gradle + ~90–100 MiB APK). Gradle cache keys on Quest patches/scripts.
- Heap is capped for GitHub-hosted runners (`~3.5 GiB`); local builds may still use upstream `-Xmx6g`.
- Assemble retries up to 5 times with backoff when Maven Central returns **429 Too Many Requests**.
- Failures here do **not** block the `scripts` CI badge path used on every PR.
- Upstream tree is pinned in [`UPSTREAM_PIN`](../UPSTREAM_PIN); version for Gradle is [`UPSTREAM_VERSION_NAME`](../UPSTREAM_VERSION_NAME) via `OVERRIDE_VERSION_NAME` (shallow fetch has no git tags). Re-roll Quest patches before moving the pin.
