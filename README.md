# math_heroes

A new Flutter project.

## Curriculum source policy

Official Yemeni Ministry of Education mathematics textbooks are the authoritative
curriculum source. Curriculum work prioritizes accuracy, completeness, and source
traceability over question volume. `generationReady` means a generator exists, not that
content was verified against a book; only authored, page-referenced banks carry
verification metadata. A local traceability audit is kept in
`docs/curriculum_traceability_audit.md`. Never reset or migrate away existing student
data when changing curriculum data.

## Development / testing student accounts

Nine shared students (`student1` … `student9`, grades 1–9, password
`111111`) are seeded automatically in debug/profile builds. See
[DEV_TEST_ACCOUNTS.md](DEV_TEST_ACCOUNTS.md) for the credentials, how to log
in, and how to disable the seed in production builds.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
