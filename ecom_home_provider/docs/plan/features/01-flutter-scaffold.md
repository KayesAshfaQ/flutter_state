# Feature 01: Flutter Mobile Project Scaffold

- **Phase:** `Phase 01`
- **Branch:** `main`
- **Commit:** `chore(scaffold): initialize Flutter mobile project with provider dependency`

## Goal
Initialize a mobile-first (`ios`, `android`) Flutter project in the repository root and declare `provider` in `pubspec.yaml` upfront so switching between `01-setstate-initial` and `02-provider-optimized` in class requires zero `flutter pub get`.

## Files
- `pubspec.yaml` (generated + `provider: ^6.1.2` added)
- Standard Flutter scaffold (`lib/main.dart`, `test/widget_test.dart`, `android/`, `ios/`, `.gitignore`, `analysis_options.yaml`)

## Acceptance Criteria
- `flutter create --org com.demo --project-name ecom_home_provider --platforms ios,android .` succeeds.
- `provider: ^6.1.2` resolves via `flutter pub get`.
- `flutter analyze` passes with 0 issues.
- `flutter test` passes baseline smoke test.
