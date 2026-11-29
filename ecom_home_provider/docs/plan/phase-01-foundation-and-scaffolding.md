# Phase 01: Foundation & Scaffolding (`main`)

## Objective
Establish a shared, offline-safe Flutter mobile foundation on `main`—including `provider` in `pubspec.yaml` upfront—so switching between `01-setstate-initial` and `02-provider-optimized` during class requires zero `flutter pub get`.

## Features in This Phase
1. **Feature 01 — Flutter Mobile Project Scaffold** (`01-flutter-scaffold.md`)
   - Mobile-first (`ios`, `android`) project scaffold + `provider: ^6.1.2`.
2. **Feature 02 — Daraz-Inspired Theme & Immutable Models** (`02-theme-and-models.md`)
   - `lib/theme/app_theme.dart` & `lib/models/home_models.dart`.
3. **Feature 03 — Offline Dummy JSON Dataset** (`03-dummy-json-dataset.md`)
   - `lib/data/dummy_data.dart` with 5 banners, 8 quick categories, 2 vouchers, 4 category tabs, and 14 products (`p1`–`p4` matching the demo script verbatim).

## Exit Criteria
- `flutter analyze` reports 0 issues.
- `flutter test` passes baseline check.
- `main` has clean atomic commits for all 3 features + updated `docs/CHANGELOG.md`.
