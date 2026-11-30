#!/usr/bin/env bash
# Rebuild docs/assets/install-demo.gif from captured step*.txt frames (Quest 3 CLI demo).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/docs/assets/install-demo-frames"
GIF="$ROOT/docs/assets/install-demo.gif"
mkdir -p "$OUT" "$ROOT/docs/assets"

for n in 01 02 03 04 05; do
  [[ -f "$OUT/step${n#0}.txt" || -f "$OUT/step$((10#$n)).txt" ]] || true
done

# Prefer step1..step5 naming used by capture
step_file() {
  case "$1" in
    01) echo "$OUT/step1.txt" ;;
    02) echo "$OUT/step2.txt" ;;
    03) echo "$OUT/step3.txt" ;;
    04) echo "$OUT/step4.txt" ;;
    05) echo "$OUT/step5.txt" ;;
  esac
}

title_for() {
  case "$1" in
    01) echo "1/5  Detect Quest 3" ;;
    02) echo "2/5  Sideload (install-quest.sh)" ;;
    03) echo "3/5  Email login UI (not QR/TV)" ;;
    04) echo "4/5  configure-quest-hardening.sh" ;;
    05) echo "5/5  Kill switch + boot e2e PASS" ;;
  esac
}

for n in 01 02 03 04 05; do
  src="$(step_file "$n")"
  [[ -f "$src" ]] || { echo "Missing $src — capture steps first" >&2; exit 1; }
  cap="$OUT/caption-${n}.txt"
  {
    echo "protonvpn-meta-quest  ·  Quest 3 e2e"
    echo "$(title_for "$n")"
    echo
    head -c 900 "$src"
  } > "$cap"
  magick -size 960x540 xc:'#0d1117' \
    -font DejaVu-Sans-Mono -pointsize 15 -fill '#c9d1d9' \
    -gravity northwest -annotate +24+28 @"$cap" \
    "$OUT/frame-${n}.png"
done

magick -delay 200 -loop 0 \
  "$OUT/frame-01.png" "$OUT/frame-02.png" "$OUT/frame-03.png" \
  "$OUT/frame-04.png" "$OUT/frame-05.png" \
  -layers Optimize "$GIF"
echo "Wrote $GIF"
