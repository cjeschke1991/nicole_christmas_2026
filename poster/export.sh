#!/bin/bash
# Usage: poster/export.sh [art-path-relative-to-poster/]   e.g. ../art/final.png
set -euo pipefail
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
URL="file://$PWD/poster.html"
[ -n "${1:-}" ] && URL="$URL?art=$1"

"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=5000 \
  --print-to-pdf="$PWD/../the-keeping-18x24.pdf" "$URL"

"$CHROME" --headless=new --disable-gpu --hide-scrollbars --virtual-time-budget=5000 \
  --window-size=1728,2304 --screenshot="$PWD/preview.png" "$URL"

echo "Wrote the-keeping-18x24.pdf and poster/preview.png"
