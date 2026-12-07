# Grade 4 Part 2 — manual review worksheet

**Date:** 2026-11-23
**Companion report:** [curriculum_grade04_part2_toc_extraction.md](curriculum_grade04_part2_toc_extraction.md)

## Rules

1. Use the PDF viewer / rendered page with your eyes. **Do not use OCR digits and do not
   call any Vision model** to fill this worksheet.
2. PDF indices below are **1-based** (same numbering as `pdftoppm -f/-l`).
3. Leave a cell as `unverified_page_ref` until you have actually read it on the page.
4. Record folios exactly as printed (Arabic-Indic `٤١` or Western `41`), then normalize
   later when updating code/data.
5. A computed lesson-start PDF index is only a hint. Accept it **only** after the Arabic
   title on that page matches the TOC row.

Source PDF:
`source_pdfs/grade_04/g04_math_p2__1oA8lfPyUp3enLnknwriMCx_7bxEFo_pW.pdf`

To render exactly the pages needed, run (no OCR, no Vision):

```sh
bash docs/render_manual_review_pages.sh
# images land in docs/manual_review_pages/ (or pass an output directory as $1)
```

This agent has **no image-input support**, so the folios cannot be read here; the
worksheet must be filled by a human viewing those images.

---

## Step 1 — Confirm the offset from clear pages

Open each page, confirm the Arabic title, then read the printed folio visually.

| PDF index | Arabic title that must be visible | Printed folio seen (write manually) | Offset `PDF − printed` | OK? |
|---:|---|---|---:|:---:|
| 9 | `مراجعة الكسور العادية` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 55 | `الكسر العشري` / `الأجزاء من عشرة` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 56 | `الأجزاء من مائة` | `unverified_page_ref` | `unverified_page_ref` | ☐ |

**Offset decision:** `unverified_page_ref`

- If the three offsets agree, write the single offset here: `__________`
- If they differ, **stop** and re-check; do not average or guess.

---

## Step 2 — Read TOC printed page numbers visually

TOC pages to open: **PDF 6** (Units 5–6) and **PDF 7** (Units 6–8).
For each row, read the printed page number from the TOC page-number column by eye.

“TOC PDF index” below is where the row appears in the TOC, **not** the lesson start.

### الوحدة الخامسة: الكسور العادية — TOC PDF 6

| # | Lesson title | TOC PDF index | Printed page in TOC (manual) |
|---:|---|---:|---|
| 1 | مراجعة الكسور العادية | 6 | `unverified_page_ref` |
| 2 | الكسور المتكافئة | 6 | `unverified_page_ref` |
| 3 | اختصار الكسور | 6 | `unverified_page_ref` |
| 4 | مقارنة الكسور | 6 | `unverified_page_ref` |
| 5 | ترتيب الكسور | 6 | `unverified_page_ref` |
| 6 | الكسور غير الحقيقية والأعداد الكسرية | 6 | `unverified_page_ref` |
| 7 | جمع الكسور المتحدة المقامات | 6 | `unverified_page_ref` |
| 8 | جمع كسرين مقام أحدهما يقبل القسمة على الآخر | 6 | `unverified_page_ref` |
| 9 | طرح كسرين مقام أحدهما يقبل القسمة على مقام الآخر | 6 | `unverified_page_ref` |
| 10 | تدريبات ومسائل على جميع الكسور | 6 | `unverified_page_ref` |
| 11 | تدريبات ومسائل على طرح الكسور | 6 | `unverified_page_ref` |
| 12 | مسائل تطبيقية | 6 | `unverified_page_ref` |
| 13 | اختبار الوحدة | 6 | `unverified_page_ref` |

### الوحدة السادسة: الكسور العشرية — TOC PDF 6–7

| # | Lesson title | TOC PDF index | Printed page in TOC (manual) |
|---:|---|---:|---|
| 14 | الكسر العشري | 6 | `unverified_page_ref` |
| 15 | مقارنة وترتيب الكسور العشرية | 6 | `unverified_page_ref` |
| 16 | جمع الكسور العشرية | 6 | `unverified_page_ref` |
| 17 | طرح الكسور العشرية | 6 | `unverified_page_ref` |
| 18 | تدريبات ومسائل على الجمع والطرح | 7 | `unverified_page_ref` |
| 19 | مسائل تطبيقية | 7 | `unverified_page_ref` |
| 20 | اختبار الوحدة | 7 | `unverified_page_ref` |

### الوحدة السابعة: الهندسة — TOC PDF 7

| # | Lesson title | TOC PDF index | Printed page in TOC (manual) |
|---:|---|---:|---|
| 21 | أنواع الزوايا | 7 | `unverified_page_ref` |
| 22 | المستقيمات المتقاطعة والمتعامدة | 7 | `unverified_page_ref` |
| 23 | المستقيمات المتوازية | 7 | `unverified_page_ref` |
| 24 | خواص المستطيل ورسمه | 7 | `unverified_page_ref` |
| 25 | رسم المستطيل إذا علم طوله وعرضه | 7 | `unverified_page_ref` |
| 26 | خواص المربع ورسمه | 7 | `unverified_page_ref` |
| 27 | رسم المربع | 7 | `unverified_page_ref` |
| 28 | المثلثات وأنواعها | 7 | `unverified_page_ref` |
| 29 | تطابق المثلثات | 7 | `unverified_page_ref` |
| 30 | اختبار الوحدة | 7 | `unverified_page_ref` |

### الوحدة الثامنة: القياس — TOC PDF 7

| # | Lesson title | TOC PDF index | Printed page in TOC (manual) |
|---:|---|---:|---|
| 31 | وحدات الطول | 7 | `unverified_page_ref` |
| 32 | محيط الأشكال الهندسية | 7 | `unverified_page_ref` |
| 33 | محيط المستطيل | 7 | `unverified_page_ref` |
| 34 | محيط المربع | 7 | `unverified_page_ref` |
| 35 | المساحة ووحدات قياسها | 7 | `unverified_page_ref` |
| 36 | مساحة المستطيل والمربع | 7 | `unverified_page_ref` |
| 37 | التقويم الهجري التقويم الميلادي | 7 | `unverified_page_ref` |
| 38 | مسائل تطبيقية | 7 | `unverified_page_ref` |
| 39 | اختبار الوحدة | 7 | `unverified_page_ref` |

---

## Step 3 — Verify lesson starts

Using the offset from Step 1 and the TOC printed pages from Step 2, open the candidate PDF
page for each lesson. Fill the start-index and folio columns only when the Arabic title
on that page matches the row.

| # | Lesson title | Expected printed page from Step 2 | Lesson-start PDF index (manual) | Printed folio on lesson page (manual) | Title matched? |
|---:|---|---|---|---|:---:|
| 1 | مراجعة الكسور العادية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 2 | الكسور المتكافئة | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 3 | اختصار الكسور | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 4 | مقارنة الكسور | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 5 | ترتيب الكسور | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 6 | الكسور غير الحقيقية والأعداد الكسرية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 7 | جمع الكسور المتحدة المقامات | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 8 | جمع كسرين مقام أحدهما يقبل القسمة على الآخر | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 9 | طرح كسرين مقام أحدهما يقبل القسمة على مقام الآخر | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 10 | تدريبات ومسائل على جميع الكسور | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 11 | تدريبات ومسائل على طرح الكسور | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 12 | مسائل تطبيقية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 13 | اختبار الوحدة | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 14 | الكسر العشري | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 15 | مقارنة وترتيب الكسور العشرية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 16 | جمع الكسور العشرية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 17 | طرح الكسور العشرية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 18 | تدريبات ومسائل على الجمع والطرح | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 19 | مسائل تطبيقية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 20 | اختبار الوحدة | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 21 | أنواع الزوايا | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 22 | المستقيمات المتقاطعة والمتعامدة | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 23 | المستقيمات المتوازية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 24 | خواص المستطيل ورسمه | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 25 | رسم المستطيل إذا علم طوله وعرضه | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 26 | خواص المربع ورسمه | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 27 | رسم المربع | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 28 | المثلثات وأنواعها | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 29 | تطابق المثلثات | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 30 | اختبار الوحدة | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 31 | وحدات الطول | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 32 | محيط الأشكال الهندسية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 33 | محيط المستطيل | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 34 | محيط المربع | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 35 | المساحة ووحدات قياسها | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 36 | مساحة المستطيل والمربع | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 37 | التقويم الهجري التقويم الميلادي | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 38 | مسائل تطبيقية | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |
| 39 | اختبار الوحدة | `unverified_page_ref` | `unverified_page_ref` | `unverified_page_ref` | ☐ |

---

## Step 4 — Title-spelling decisions

Tick after checking the printed TOC visually.

- ☐ `جمع الكسور المتحدة المقامات`
- ☐ `المستقيمات المتقاطعة والمتعامدة`
- ☐ `التقويم الهجري التقويم الميلادي`
- ☐ Other correction: `______________________________`

## Step 5 — Unit 6 structure decision

The TOC lists one lesson `الكسر العشري`. The current seed/bank has three separate topics
inside it:

- `g4_p2_t6` — `الأجزاء من عشرة`
- `g4_p2_t7` — `الأجزاء من مائة`
- `g4_p2_t8` — `الأعداد الكسرية في صورة كسور عشرية`

Decision (tick one):

- ☐ Keep them as sub-skills under `الكسر العشري` (recommended by current OCR evidence).
- ☐ Promote/collapse them into separate canonical lessons.

**Important:** keep the existing topic ids either way so saved exam selections continue
to work.

---

## Step 6 — Apply results

Only after manual confirmation:

1. Replace `unverified_page_ref` in the companion report with the confirmed printed pages.
2. Set `pageReference` / `sourcePage` in code only for rows whose title and folio were
   both visually matched.
3. Leave every other row as `null` / `unverified_page_ref`.
4. Do not change question text, ids, or verification status based on OCR alone.
5. Re-run `flutter analyze` and `flutter test` if any tracked Dart file is changed.

**Reviewer:** `__________________`
**Date:** `__________________`
