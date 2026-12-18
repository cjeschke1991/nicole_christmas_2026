#!/bin/bash
# Usage: poster/export.sh [art-path-relative-to-poster/] [output-name]
#   e.g. poster/export.sh ../art/final.jpg the-keeping-18x24
set -euo pipefail
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
URL="file://$PWD/poster.html"
[ -n "${1:-}" ] && URL="$URL?art=$1"
NAME="${2:-the-keeping-18x24}"
PREVIEW="preview.png"
[ "$NAME" != "the-keeping-18x24" ] && PREVIEW="preview-$NAME.png"

"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=5000 \
  --print-to-pdf="$PWD/../$NAME.pdf" "$URL"

"$CHROME" --headless=new --disable-gpu --hide-scrollbars --virtual-time-budget=5000 \
  --window-size=1728,2304 --screenshot="$PWD/$PREVIEW" "$URL"

echo "Wrote $NAME.pdf and poster/$PREVIEW"
