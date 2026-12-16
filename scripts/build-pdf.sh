#!/usr/bin/env bash
# Prints index.html to Ahmed_Ashraf_CV.pdf with headless Chrome, then checks it has 2 A4 pages.
# Usage: bash scripts/build-pdf.sh   (CHROME=/path/to/chrome-or-edge to override)
set -euo pipefail
cd "$(dirname "$0")/.."

CHROME="${CHROME:-$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)}"
[ -n "$CHROME" ] || { echo "No Chrome found, set CHROME=" >&2; exit 1; }

PORT=8765
python3 -m http.server "$PORT" --bind 127.0.0.1 >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null || true' EXIT
for _ in $(seq 1 50); do
  curl -fs "http://127.0.0.1:$PORT/index.html" >/dev/null && break
  sleep 0.2
done

PROFILE="$(mktemp -d)"
"$CHROME" --headless=new --no-sandbox --disable-gpu --no-pdf-header-footer \
  --user-data-dir="$PROFILE" --virtual-time-budget=5000 \
  --print-to-pdf="$PWD/Ahmed_Ashraf_CV.pdf" "http://127.0.0.1:$PORT/index.html"

python3 - <<'PY'
import re, sys
data = open("Ahmed_Ashraf_CV.pdf", "rb").read()
pages = len(re.findall(rb"/Type\s*/Page[^s]", data))
print(f"Ahmed_Ashraf_CV.pdf: {len(data)} bytes, {pages} pages")
sys.exit(0 if pages == 2 else 1)
PY
