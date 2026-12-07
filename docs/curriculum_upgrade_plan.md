# Plan: Grade-driven curriculum (exams reflect the official math books)

**Source:** `source_pdfs/grade_01..grade_09` — Yemeni MoE math textbooks (2 parts per grade, Arabic).
The embedded text layer is unusable (only page headers extract), so pages are rendered to PNG and read visually.

**Goal:** When a student registers with grade N (1–9), generated exams draw their topics, number ranges, and
question kinds from that grade's textbook units — with the existing 100-level system acting as the in-grade
progression (currentLevel slices into the grade syllabus).

## Phases

- **A — Curriculum extraction.** For each grade's two PDFs: render TOC + unit-start pages, read them, and write
  one structured curriculum file per grade (`lib/core/curriculum/grade_XX.dart`): ordered units → lesson titles →
  operation type → numeric range → supported question kinds → book page reference.
- **B — Curriculum model in code.** `GradeCurriculum` model + grade lookup. `ExamConfig`/`DifficultyProfile`
  consume curriculum caps/topic slices; fallback to the current heuristic when a grade has no curriculum yet.
- **C — New question kinds.** First set (all work as 4-choice MCQs): number↔words, expanded form, compare
  (>＜=), rounding. Extend `QuestionKind`, tokens, spoken text, explanations; choice generation per kind.
- **D — Flow integration.** Signup already collects grade 1–9; daily/level/retry exams draw from the grade
  syllabus; labels show unit/lesson names; parent dashboard shows them.
- **E — Tests.** Per-grade generator tests verifying bounds and allowed kinds; curriculum data integrity tests.
  No DB schema change (topic selection is runtime logic) → migration-safe.
- **F — Rollout.** Pilot grade 5 end-to-end first; then grades 1–4, then 6–9.

## Decisions
- Grades 7–9 include only arithmetic-grade topics in pass 1; non-arithmetic lessons are marked
  "coming later" on the level screen.
- Word problems / interactive entry modes are a later phase.
- Keep LAN/security work and data-loss mitigations untouched.

## Status log
- 2026-11-23: added an outline↔seed consistency regression test in
  `test/core/curriculum_provenance_test.dart`. It verifies every topic id referenced by
  `docs/curriculum_grade04_part2_titles.json` exists in the seed, and that the outline still
  has no printed page refs and contains no questions. Also versioned the audited unwired
  fractions draft via a `.gitignore` exception. `flutter analyze` clean, 193 tests pass.
- 2026-11-23: parked the four `g7_p2_*` topics (`generationReady: false`) because
  `source_pdfs/grade_07/` has only Part 1. Topic ids/titles were preserved, so saved exam
  selections and student progress are untouched. Added a guard test in
  `test/core/curriculum_provenance_test.dart`. Corrected readiness totals to 74 ready
  (62 without a page reference); the earlier 46/35 figures were stale because
  `generationReady` defaults to `true`. A DB-level test in
  `test/database/curriculum_tables_test.dart` proves a saved `g7_p2_t1` selection survives
  re-seeding of the parked flags after a database reopen. `flutter analyze` clean,
  193 tests pass after the later outline↔seed regression test was added.
- 2026-11-23: Grade 4 Part 2 TOC/title extraction completed with Arabic OCR only
  (no Vision calls, no digit OCR as page evidence). See
  [curriculum_grade04_part2_toc_extraction.md](curriculum_grade04_part2_toc_extraction.md).
  Extracted 39 lesson titles across Units 5–8 and confirmed PDF indices 9, 55 and 56
  by matching Arabic title/header text. A
  [structured JSON outline](curriculum_grade04_part2_titles.json) was written with
  `null`/`unverified_page_ref` page fields. Printed page numbers and the PDF↔printed offset
  remain `unverified_page_ref`/`null` pending manual visual review. A fillable
  [manual review worksheet](curriculum_grade04_part2_manual_review_worksheet.md) was
  prepared for that purpose. The unwired
  [fractions draft audit](grade4_part2_fractions_draft_audit.md) was also recorded;
  the draft remains unwired and unverified, and its uncertain page/lesson fields are now
  explicitly `null`/`unverified_page_ref` with original claims kept under `legacyClaims`.
  No curriculum code, active question bank or student data changed.
- 2026-11-23: traceability audit recorded in [curriculum_traceability_audit.md](curriculum_traceability_audit.md).
  Current seed has 78 topics (12 with page references, 74 `generationReady` after the
  same-day Grade 7 parking correction); only the
  Grade 4 Part 2 Unit 6 bank is page-verified authored content. The 68-topic/91-test
  figures below describe the earlier pivot phase, not the current tree. No curriculum
  data or student data was changed by the audit.
- 2026-11-07: plan reviewed and approved by user (verbal); starting Phase A with grade 5 pilot.
- 2026-11-08: Grade 5 Phase A extraction complete (both parts).
- 2026-11-08: **Grade 5 pilot wired end-to-end.** Phases B, C, D-lite, E done; `flutter analyze` clean, all 76 tests green.
  - `lib/core/curriculum/grade_curriculum.dart`: `CurriculumUnit`/`CurriculumLesson`/`GradeRanges`/`GradeCurriculum`
    (level→unit slicing, early↔late range interpolation, lesson labels).
  - `lib/core/curriculum/grade_05.dart`: full grade-5 syllabus (10 units, book page refs); decimals/fractions flagged
    for a later pass in mixed ops.
  - `lib/core/curriculum/curriculum_registry.dart`: grade→curriculum lookup (null → legacy heuristics).
  - `lib/shared/models/difficulty_profile.dart`: caps consult the grade curriculum when present (level-based exams);
    curriculum label + number-sense accessors.
  - `lib/core/utils/arabic_number_words.dart`: Arabic numeral→words formatter (up to 999,999,999).
  - `lib/shared/models/enums.dart` + `question.dart`: new MCQ kinds `numberWords`, `expandedForm`, `compareNumbers`,
    `rounding`; nullable `topicLabel`.
  - `lib/core/services/quiz_builder_service.dart`: mixed/daily exams draw curriculum kinds (~25% of slots; only when
    the kind is in the grade's supported list); topic label attached to all grade-5 questions.
  - `lib/features/quiz/quiz_screen.dart`: shows the unit/lesson label under the question.
  - Tests: `test/core/curriculum_test.dart`, `test/core/arabic_number_words_test.dart`,
    `test/core/quiz_builder_curriculum_test.dart`; legacy `difficulty_profile_test.dart` updated to document the
    grade-5 curriculum exception (level 1 → +100, not +10).
  - No DB schema change (runtime topic selection only) → data/test migration-safe.

### Grade 5 curriculum (from source_pdfs/grade_05, parts 1+2, read visually from TOC pages)

Part 1 book (130 pages):
- Unit 1 الأعداد والعمليات (ch.1): الأعداد حتى مئات الملايين: قراءة وكتابة الأعداد، منازل الأعداد (ورقة المنازل)،
  المقارنة والترتيب، التقريب إلى أقرب عشرة/مئة/ألف، جمع الأعداد، طرح الأعداد.
- Unit 2 المتوازي (الجمع والطرح المركّبان): الجمع المركب، الطرح المركب، مسائل تطبيقية.
- Unit 3 الضرب (ج.2 حصّة): الخصائص (التبادل/التجميع)، الضرب على مضاعفات ١٠/١٠٠/١٠٠٠، تقدير ناتج الضرب،
  ضرب عددين من ٣ خانات، مسائل تطبيقية.
- Unit 4 القسمة: القسمة على عدد من خانة واحدة، القسمة على مضاعفات ١٠، تقدير ناتج القسمة، القسمة على عدد من
  خانتين، مسائل تطبيقية.
- Unit 5 الأعداد الأولية (العوامل والقوى): الأعداد الأولية والقوى، القاسم المشترك الأكبر، المضاعفات المشتركة
  الأصغر.

Part 2 book (161 pages):
- Unit 5 (continued numbering in-country) الكسور: ٥-١ الأعداد الكسرية، ٥-٢ الكسور المتساوية، ٥-٣ جمع الكسور (ص19)،
  ٥-٤ طرح الكسور (ص24)، ٥-٥ تدريبات ومسائل (ص29)، ٥-٦ ضرب الكسور (ص33)، ٥-٧ قسمة الكسور (ص38)،
  ٥-٨ تدريبات وتمارين (ص43)، ٥-٩ مسائل تطبيقية (ص47)، ٥-١٠ اختبار الوحدة (ص50). [Earlier "mixed-fraction" ambiguity
  resolved: the label is «طرح الكسور», no mixed-fraction lesson in TOC.]
- Unit 6 الأعداد الاعشرية: ٦-١ قراءة وكتابة الأعداد الاعشرية، ٦-٢ مقارنة والترتيب، ٦-٣ التقريب،
  ٦-٤ الجمع والطرح، ٦-٥ الضرب، ٦-٦ القسمة، ٦-٧ التحويل (كسور عشرية ↔ اعشار).
- Units 7–10 (المندسة والقياس/الإحصاء): قياس الزوايا، متوازي الأضلاع، مساحة المستقيم/المثلث/المعين، رسم الأشكال
  (قطعة/زاوية/مثلث/متوازي اعتراض)، مسائل تطبيقية؛ بعض الروايات تحتاج مراجعة بعرض الفعل (تم وسمها مؤقتاً).

Engine mapping record:
- Number caps: G5 add/sub ≤ 9,999,999 (مئات الملايين → but arithmetic is محدود within millions; cap set conservatively at 99,999,999 for place-value questions only), mul ≤ 999×999+2-digit×1-digit, div ≤ 4-digit by 1/2-digit, fractions denominator ≤ 12 mixed small sets, decimals up to 4 decimal digits ops ≤ 100.
- Question kinds grade-5 specific: number↔words (up to millions), expanded form, compare (&gt;/&lt;/=), rounding,
  order; fractions sort-of; decimals comparison — all MCQ-able.

## Pivot phase — Interactive topic-filtered exam platform (status nov 2026)

Implemented for grades 1–9 (prompt map seeded verbatim; PDF extraction for grades
1–4/6–9 still pending, page refs known only for grade 5):

- **DB v4 (additive):** new tables `curriculum_topics` (68 rows upserted from
  `curriculumTopicSeed` on every `beforeOpen`, idempotent) and
  `exam_topic_selections` (per profile+grade+part JSON checklist), plus nullable
  `answer_records.topic_id`. v1→v4 legacy migration guarded: creates
  `answer_records` fresh when a pre-v1 DB lacks it. No existing column changed.
- **Topic seed:** `lib/core/curriculum/topic_seed.dart` — 68 topics
  (9/8/8/7/7/7/8/7/7 per grade), ids `g{g}_p{12}_t{n}`, `generationReady`
  flags (~36 ready). Not-ready topics show disabled with «قريباً».
- **Generation:** `topic_question_factory.dart` — one builder per ready topic,
  fallback addition builder for unknown ids. New QuestionKinds wired
  exhausting into section=mixed. `quiz_builder_service.generate()` dispatches
  to `_generateTopicFiltered` when `topicIds` non-empty (round-robin over
  selected ready topics, strength from examMode/difficulty level).
- **Adaptive pass 1 (documented design):** `generateAdaptiveTiers(config)` yields
  one pool per strength tier (easy/medium/hard), each questionCount long.
  Quiz screen starts healthy at easy tier and, from question 3 onward, swings
  up (recent accuracy ≥0.67) or down (≤0.16, ≥2 answered) one tier at a time,
  swapping the upcoming slot from the tier queue. Fixed total length keeps
  reward/results math untouched; force-finish padding still works.
- **Exam setup screen:** `lib/features/quiz/topic_exam_setup_screen.dart` at
  route `/topic-exam`, home tile «امتحان المواضيع». Part selector, topic
  checklist + تحديد الكل/إلغاء الكل, mode (quick/full/timed/adaptive), count
  slider bounded per mode (5–10 / 15–20), timer minutes for timed, difficulty
  easy/medium/hard/mixed. Selection persists via DB.
- **Tests:** 15 new (seed integrity, factory validity for all ready topics ×
  strengths, topic dispatch/count/not-ready filtering, adaptive tier shapes,
  fresh-DB seeding, selection persistence round-trip). Migration v1 test
  extended implicitly to v4. Full suite: 91 passing, analyze clean.
