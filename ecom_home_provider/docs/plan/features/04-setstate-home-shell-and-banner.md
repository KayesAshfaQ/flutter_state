# Feature 04: Giant `HomeScreen` Shell, Pinned Search Bar & Collapsible Banner

- **Phase:** `Phase 02`
- **Branch:** `01-setstate-initial`
- **Commit:** `feat(setstate): add HomeScreen StatefulWidget shell with SliverAppBar and banner`

## Goal
Create the monolithic `HomeScreen` `StatefulWidget` on branch `01-setstate-initial`, starting with `SliverAppBar(pinned: true)`, the pinned Daraz-style search bar (UI-only with SnackBar feedback), and the collapsible manual-swipe `PageView` banner carousel with the `1/5` indicator pill and `debugPrint()` rebuild traps.

## Files
- `lib/main.dart` — launches `EcomDemoApp` with `AppTheme.lightTheme` and `HomeScreen`
- `lib/screens/home_screen.dart` — initial `StatefulWidget` shell with `CustomScrollView` + `SliverAppBar`
- `test/widget_test.dart` — updated smoke test for `EcomDemoApp` until replaced in Feature 08

## Acceptance Criteria
- Search bar remains pinned at the top while the banner collapses smoothly on scroll.
- Swiping `Key('banner_page_view')` updates `Key('banner_indicator')` from `1/5` to `2/5` via `setState()` and emits red rebuild logs.
- `PageController` is disposed cleanly in `dispose()`.
- `flutter analyze` reports 0 issues and `flutter test` passes.
