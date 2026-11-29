# Feature 08: Branch 1 Widget & Full-Rebuild Verification Tests

- **Phase:** `Phase 02`
- **Branch:** `01-setstate-initial`
- **Commit:** `test(setstate): add widget tests verifying UI and full-tree rebuild cascade`

## Goal
Replace the default Flutter counter test with a comprehensive widget test suite on `01-setstate-initial` verifying zero layout overflow at `390x844`, full UI interactions, and proving via captured `debugPrint` logs that a single Heart tap rebuilds the entire `HomeScreen` tree.

## Files
- `test/setstate_rebuilds_test.dart` — UI + full-tree rebuild cascade tests
- Removed `test/widget_test.dart`

## Acceptance Criteria
- `flutter analyze` reports 0 issues.
- `flutter test` passes all tests in `test/setstate_rebuilds_test.dart`.
