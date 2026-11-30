#!/usr/bin/env bash
# Shallow-fetch ProtonVPN/android-app at the pin Quest patches apply against.
# Override with PROTONVPN_ANDROID_APP_REF=<sha|tag|branch> when refreshing patches.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="$ROOT/android-app"
# Known-good tip for patches/0001 + 0002 (refresh pin when re-rolling patches).
DEFAULT_REF="fd1cb1dd108888e57b36ce8d7cc1dcdc25517c61"
REF="${PROTONVPN_ANDROID_APP_REF:-$DEFAULT_REF}"
if [[ -d "$TARGET/.git" ]]; then
  echo "android-app already present ($(git -C "$TARGET" rev-parse --short HEAD 2>/dev/null || echo unknown))"
  exit 0
fi

git_lfs_env=( -c filter.lfs.smudge= -c filter.lfs.process= -c filter.lfs.required=false )
export GIT_LFS_SKIP_SMUDGE=1

mkdir -p "$TARGET"
git "${git_lfs_env[@]}" -C "$TARGET" init
git "${git_lfs_env[@]}" -C "$TARGET" remote add origin https://github.com/ProtonVPN/android-app.git
git "${git_lfs_env[@]}" -C "$TARGET" fetch --depth 1 origin "$REF"
git "${git_lfs_env[@]}" -C "$TARGET" checkout --force FETCH_HEAD
echo "Checked out ProtonVPN/android-app @ $(git -C "$TARGET" rev-parse HEAD) (requested $REF)"

# shellcheck source=resolve-android-sdk.sh
source "$ROOT/scripts/resolve-android-sdk.sh"
export ANDROID_HOME="$(resolve_android_sdk)"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
write_local_properties_sdk "$TARGET/local.properties" "$ANDROID_HOME"
"$ROOT/scripts/apply-quest-patch.sh"
