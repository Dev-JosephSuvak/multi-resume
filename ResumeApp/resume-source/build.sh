#!/usr/bin/env bash
# Rebuild the resume PDF from resume.html + resume.css.
# Usage: ./build.sh [output.pdf]
set -euo pipefail
cd "$(dirname "$0")"
OUT="${1:-Joseph-Suvak-Resume.pdf}"
CHROME="$(command -v google-chrome || command -v chromium || command -v chromium-browser)"
"$CHROME" --headless=new --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="$OUT" "file://$PWD/resume.html" 2>/dev/null
echo "Wrote $OUT"
