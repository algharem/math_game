# Grade 4 Part 2 — TOC/title OCR extraction (Arabic text only)

**Date:** 2026-11-23
**Status:** titles extracted; printed page numbers **not verified**

## Scope and policy

This report records Grade 4 Part 2 units 5–8 from the official Yemeni MoE textbook. It
was produced under the current restriction: **no Vision-model calls and no OCR digit
output as evidence for page numbers**. Only Arabic text from the table of contents and
from a few clearly identified content pages was used.

The official textbook remains the sole authoritative curriculum source. No question
content was authored or changed by this pass, and no student data was touched.

## Source

- PDF: `source_pdfs/grade_04/g04_math_p2__1oA8lfPyUp3enLnknwriMCx_7bxEFo_pW.pdf`
- PDF page count: 154 (`pdfinfo`)
- TOC pages inspected: **PDF indices 6 and 7** (1-based PDF page indices)
- Content spot-checks: **PDF indices 9, 55 and 56**

### Method

1. Rendered TOC pages at 300 dpi with `pdftoppm`.
2. Split each TOC page into left/right crops so Arabic columns could be OCRed separately.
3. OCRed crops with Arabic trained data only:

   ```sh
   TESSDATA_PREFIX=/tmp/opencode/tessdata tesseract <crop> stdout -l ara --psm 6
   ```

4. Kept Arabic lesson/unit titles. Discarded all digit/Arabic-numeral output from the
   same OCR runs; it is **not** used here as page-number evidence.
5. Spot-checked three content pages by Arabic title/header text only. Their PDF page
   indices are known from the `pdftoppm -f/-l` selection, not from OCR digits.

Only obvious OCR noise was normalized (for example `الخخامسة` → `الخامسة`,
`المريع` → `المربع`). Where a reading remained ambiguous, it is flagged for manual
review rather than silently corrected.

## Structured outline

A machine-readable version of the tables below is kept at
[curriculum_grade04_part2_titles.json](curriculum_grade04_part2_titles.json). It contains
4 units and 39 lessons, with `printedPageRef: null` and
`pageRefStatus: "unverified_page_ref"` on every lesson, plus the known links to existing
seed topic ids. It contains no questions and is not wired into generation.

## Confirmed from Arabic OCR

### TOC title rows

The following unit and lesson titles were read from the Arabic text of TOC PDF pages 6
and 7. “TOC PDF index” is where the row appears in the **table of contents**, **not**
the page where the lesson starts.

| Unit | Lesson title (OCR-cleaned Arabic) | TOC PDF index | Printed page ref |
|---|---|---:|---|
| الوحدة الخامسة: الكسور العادية | مراجعة الكسور العادية | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | الكسور المتكافئة | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | اختصار الكسور | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | مقارنة الكسور | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | ترتيب الكسور | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | الكسور غير الحقيقية والأعداد الكسرية | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | جمع الكسور المتحدة المقامات | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | جمع كسرين مقام أحدهما يقبل القسمة على الآخر | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | طرح كسرين مقام أحدهما يقبل القسمة على مقام الآخر | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | تدريبات ومسائل على جميع الكسور | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | تدريبات ومسائل على طرح الكسور | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | مسائل تطبيقية | 6 | `unverified_page_ref` |
| الوحدة الخامسة: الكسور العادية | اختبار الوحدة | 6 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | الكسر العشري | 6 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | مقارنة وترتيب الكسور العشرية | 6 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | جمع الكسور العشرية | 6 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | طرح الكسور العشرية | 6 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | تدريبات ومسائل على الجمع والطرح | 7 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | مسائل تطبيقية | 7 | `unverified_page_ref` |
| الوحدة السادسة: الكسور العشرية | اختبار الوحدة | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | أنواع الزوايا | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | المستقيمات المتقاطعة والمتعامدة | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | المستقيمات المتوازية | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | خواص المستطيل ورسمه | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | رسم المستطيل إذا علم طوله وعرضه | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | خواص المربع ورسمه | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | رسم المربع | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | المثلثات وأنواعها | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | تطابق المثلثات | 7 | `unverified_page_ref` |
| الوحدة السابعة: الهندسة | اختبار الوحدة | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | وحدات الطول | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | محيط الأشكال الهندسية | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | محيط المستطيل | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | محيط المربع | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | المساحة ووحدات قياسها | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | مساحة المستطيل والمربع | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | التقويم الهجري التقويم الميلادي | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | مسائل تطبيقية | 7 | `unverified_page_ref` |
| الوحدة الثامنة: القياس | اختبار الوحدة | 7 | `unverified_page_ref` |

TOC rows such as `تدريبات صفية` and `تمارين ومسائل` appear under many lessons. They are
exercise columns, not separate numbered lessons, so they are intentionally omitted from
the lesson table.

### Content pages checked by title/header only

These PDF indices are confirmed because the page image was rendered from an explicit
page selection and the Arabic title text matched the TOC text. The printed folio digits
on the same pages were **not** used.

| PDF page index (1-based) | Arabic text confirmed by OCR | Relation to TOC |
|---:|---|---|
| 9 | `مراجعة الكسور العادية` | Unit 5 lesson title |
| 55 | `الكسر العشري`, `الأجزاء من عشرة` | Unit 6 lesson title + subheading |
| 56 | `الأجزاء من مائة` | subheading under Unit 6 `الكسر العشري` |

## Page-offset finding

**The PDF-index ↔ printed-page offset is not confirmed.**

The TOC contains printed page numbers, but their digit OCR was deliberately discarded.
The three content spot-checks confirm only which PDF indices carry the matching Arabic
titles; they do not establish the printed folio value without a visual check of the
printed number.

Therefore:

- no printed page number from this pass is promoted to a verified `sourcePage`;
- all lesson rows above carry `unverified_page_ref`;
- in code-facing fields that require an integer or `null`, the correct value for these
  rows is **`null`** until a manual visual check confirms the folio;
- the previous Unit 6 assumption “printed ٤١–٧٢ ↔ PDF ٥٥–٨٦” remains **unconfirmed** in
  this pass. The existing bank is left untouched, but its printed-page metadata should
  not be cited as newly verified evidence.

## Reconciliation with existing seed/bank data

- `g4_p2_t5` currently uses unit name `الكسور`; the TOC title is
  `الوحدة الخامسة: الكسور العادية`. Prefer the TOC wording in future curriculum labels.
- Unit 6 TOC has **7 main lessons**. The seed/bank has **9 topics**:
  `g4_p2_t6` `الأجزاء من عشرة`, `g4_p2_t7` `الأجزاء من مائة` and
  `g4_p2_t8` `الأعداد الكسرية في صورة كسور عشرية` correspond to content developed inside
  the single TOC lesson `الكسر العشري`. They should be treated as **sub-skills**, not as
  evidence of three separate TOC lessons. The remaining six seed titles match the TOC
  lessons `مقارنة وترتيب الكسور العشرية` … `اختبار الوحدة`.
- No seed id, bank id, question text, verification status or source page was changed in
  this pass. Topic ids must remain stable so saved exam selections keep working.

## Manual visual review checklist

A fillable worksheet is provided at
[curriculum_grade04_part2_manual_review_worksheet.md](curriculum_grade04_part2_manual_review_worksheet.md).
Use it to record observations by eye; leave every unverified cell as
`unverified_page_ref`.

1. Read the printed folio visually on PDF pages **9, 55 and 56**. Use those clear pages
   to compute the PDF-index ↔ printed-page offset once, then apply it consistently.
2. Visually confirm the printed numbers in the TOC rows for Units 5–8; do not reuse the
   discarded digit OCR.
3. Confirm the exact spelling of OCR-cleaned titles, especially:
   - `جمع الكسور المتحدة المقامات`
   - `المستقيمات المتقاطعة والمعامدة`
   - `التقويم الهجري التقويم الميلادي`
4. Decide whether `الأجزاء من عشرة`, `الأجزاء من مائة` and
   `الأعداد الكسرية في صورة كسور عشرية` remain sub-skills under `الكسر العشري` or are
   promoted/collapsed in the canonical curriculum model. Keep the existing topic ids
   either way.
5. After step 1, replace `unverified_page_ref` with confirmed printed pages only for the
   rows that were actually checked. Leave the rest as `null`/`unverified_page_ref`.

## Files touched by this extraction

- This report: `docs/curriculum_grade04_part2_toc_extraction.md`
- Manual review worksheet: `docs/curriculum_grade04_part2_manual_review_worksheet.md`
- Structured title outline: `docs/curriculum_grade04_part2_titles.json`
- Status notes added to `docs/curriculum_traceability_audit.md`
- Status log entry added to `docs/curriculum_upgrade_plan.md`

No tracked Dart/DB/question-bank file was modified by this pass.
