#!/usr/bin/env bash
# Render only the pages needed for the Grade 4 Part 2 manual folio review.
# This script does NOT run OCR and does NOT call any Vision model. It only
# produces page images for a human to inspect by eye.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PDF="$ROOT/source_pdfs/grade_04/g04_math_p2__1oA8lfPyUp3enLnknwriMCx_7bxEFo_pW.pdf"
OUT="${1:-$ROOT/docs/manual_review_pages}"

if [[ ! -f "$PDF" ]]; then
  echo "Source PDF not found: $PDF" >&2
  exit 1
fi

command -v pdftoppm >/dev/null 2>&1 || {
  echo "pdftoppm is required (poppler-utils)." >&2
  exit 1
}

mkdir -p "$OUT"

# TOC pages (Unit titles and lesson rows) and the three clear folio pages.
for page in 6 7 9 55 56; do
  pdftoppm -f "$page" -l "$page" -r 300 -png -singlefile \
    "$PDF" "$OUT/pdf_$(printf '%03d' "$page")"
  echo "rendered PDF $page -> $OUT/pdf_$(printf '%03d' "$page").png"
done

cat <<EOF

Open these files in an image viewer and read the printed folio with your eyes:

  $OUT/pdf_009.png   -> worksheet Step 1 (title: مراجعة الكسور العادية)
  $OUT/pdf_055.png   -> worksheet Step 1 (title: الكسر العشري / الأجزاء من عشرة)
  $OUT/pdf_056.png   -> worksheet Step 1 (title: الأجزاء من مائة)

  $OUT/pdf_006.png   -> worksheet Step 2 (TOC: Units 5-6)
  $OUT/pdf_007.png   -> worksheet Step 2 (TOC: Units 6-8)

Fill docs/curriculum_grade04_part2_manual_review_worksheet.md by hand.
Do NOT use OCR digits or any Vision model to read the folios.
EOF
