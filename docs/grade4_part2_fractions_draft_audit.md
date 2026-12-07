# Audit: `question_bank/grade4_part2_fractions.json`

**Date:** 2026-11-23
**Status:** unwired, unverified draft — do not use for generation

## Scope

This is an audit of a local ignored draft file:

`question_bank/grade4_part2_fractions.json`

It is **not imported or referenced by any Dart code** in this repository. A repository-wide
search found mentions only in curriculum documentation, not in runtime code.
The file is under `question_bank/`, which is ignored by `.gitignore`.

The arithmetic in the five questions was checked internally and is correct, but internal
correctness is not textbook provenance. No printed page or lesson code in this file has
been visually confirmed against the official Yemeni textbook.

## Metadata problems

| Field | Value in draft | Finding |
|---|---|---|
| `meta.unit` | `الكسور العادية` | Matches the TOC unit title for Grade 4 Part 2 Unit 5. |
| `meta.unitNumber` | `5` | Matches TOC Unit 5. |
| `meta.textbookPages` | `٧–٥١` | Ambiguous/reversed-looking range; not confirmed. Treat as `unverified_page_ref`. |
| `meta.source` | names the official book | Good provenance intent, but no page verification artifact accompanies it. |
| `meta.generatedAt` | `2026-11-16` | Generation date, not verification date. |
| `verificationStatus` | absent | The draft has no explicit unverified marker. |
| `sourcePage` fields | integers 24, 31, 33, 41 | Unconfirmed printed-page guesses; must become `null` or `unverified_page_ref`. |

## Question-by-question reconciliation

TOC lesson titles used here come from
[curriculum_grade04_part2_toc_extraction.md](curriculum_grade04_part2_toc_extraction.md).
The numeric lesson codes below are the draft’s own values; they are **not** confirmed by
OCR and are compared only by ordinal position in the extracted TOC.

| # | id | Draft `lessonReference` | Draft `sourcePage` | Draft skill/topic | TOC Unit 5 comparison | Status |
|---:|---|---|---|---|---|---|
| 1 | `g4_p2_fractions_001` | `٥-٧` | 31 | جمع الكسور المتشابهة المقامات | Ordinal 7 = `جمع الكسور المتحدة المقامات` — plausible topic match | Page unverified; reference not confirmed |
| 2 | `g4_p2_fractions_002` | `٥-١٠` | 41 | طرح الكسور المتشابهة المقامات | Ordinal 10 = `تدريبات ومسائل على جميع الكسور`, not a standalone subtraction lesson; TOC also has subtraction at ordinals 9 and 11 | Reference inconsistent |
| 3 | `g4_p2_fractions_003` | `٥-٧` | 33 | جمع الأعداد الكسرية | Reuses `٥-٧` from question 1; TOC ordinal 6 = `الكسور غير الحقيقية والأعداد الكسرية`, ordinal 7 = addition of like denominators | Duplicate/ambiguous reference |
| 4 | `g4_p2_fractions_004` | `٥-٥` | 24 | ترتيب الكسور | Ordinal 5 = `ترتيب الكسور` — plausible topic match | Page unverified; reference not confirmed |
| 5 | `g4_p2_fractions_005` | absent | absent | مسألة كلامية على الكسور | No `unit`, `lessonReference` or `sourcePage`; likely belongs to `مسائل تطبيقية` (ordinal 12) but this is not recorded | Schema-incomplete |

### Schema inconsistency in question 5

Unlike questions 1–4, question 5 has no:

- `unit`
- `lessonReference`
- `sourcePage`

It still has `subtitle`, `question`, `spokenText`, `choices`, `correctAnswer`,
`explanation`, `skill` and `difficulty`. Any importer would need a fallback path; adding
one would risk inventing provenance. Do not add a guessed reference.

## Answer-format mismatch with the app

The authored Unit 6 bank stores `correctAnswer` as an **index into `choices`**, so decimal
strings render safely. This draft stores `correctAnswer` as the display string itself
(for example `٥/٧`). Wiring it directly into `Unit6QuestionBank`-style generation would
require an adapter. That adapter must not silently convert the draft’s current
`sourcePage` integers into verified metadata.

## Applied corrections (2026-11-23)

The draft was **not deleted and not wired**. Its uncertainty is now explicit in the file
itself:

- `meta.textbookPages` → `unverified_page_ref`
- `meta.verificationStatus` → `unverified_page_ref`
- every question `sourcePage` → `null`
- every question `lessonReference` → `unverified_page_ref`
- question 5 gained the missing `unit`, `lessonReference` and `sourcePage` fields
- every question gained `verificationStatus: "unverified_page_ref"`

The original values were preserved under `legacyClaims` (`textbookPages`,
`lessonReference`, `sourcePage`) so no provenance claim was silently lost. The JSON was
validated with `python3 -m json.tool`.

## Remaining recommendation

1. **Do not wire this draft into generation.**
2. After the
   [manual review worksheet](curriculum_grade04_part2_manual_review_worksheet.md) is
   filled, revisit each question. Only then either author a page-verified bank entry or
   discard the draft.
3. Use `legacyClaims` only as historical evidence. Never promote those values to
   `sourcePage` without a visual match of the printed folio and the Arabic lesson title.

No student data, question bank wiring, or generated-question behaviour was changed by
this audit.
