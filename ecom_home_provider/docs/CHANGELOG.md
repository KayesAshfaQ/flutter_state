# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and every micro-commit adheres to the standardized entry template below:

```markdown
### [YYYY-MM-DD] `<type>(<scope>): <short description>`
- **Branch:** `<main | 01-setstate-initial | 02-provider-optimized>`
- **Phase:** `Phase XX`
- **Feature Plan:** [`XX-feature-slug.md`](./plan/features/XX-feature-slug.md)
- **Added:**
  - `path/to/file` — concise purpose
- **Changed:**
  - `path/to/file` — concise summary (or `None`)
- **Verification:** `flutter analyze` (0 issues), `flutter test` (N/N passed)
```

---

## [Unreleased]

### [2026-11-29] `test(setstate): add widget tests verifying UI and full-tree rebuild cascade`
- **Branch:** `01-setstate-initial`
- **Phase:** `Phase 02`
- **Feature Plan:** [`08-setstate-rebuild-tests.md`](./plan/features/08-setstate-rebuild-tests.md)
- **Added:**
  - `test/setstate_rebuilds_test.dart` — widget tests verifying `390x844` layout, scrolling, filtering, cart flow, and full-tree rebuild cascade on single Heart tap
  - `docs/plan/features/08-setstate-rebuild-tests.md` — Feature 08 plan
- **Changed:**
  - `lib/screens/home_screen.dart` — wrapped Trust Strip, Voucher Center, and Daily Shera Deals row headers with `Expanded`/`Flexible` to prevent overflow on narrow screens
  - `docs/plan/README.md` — marked Feature 08 and Phase 02 as `Done`
- **Removed:**
  - `test/widget_test.dart` — replaced by `test/setstate_rebuilds_test.dart`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (2/2 passed)

### [2026-11-29] `feat(setstate): add bottom navigation bar and cart tab view`
- **Branch:** `01-setstate-initial`
- **Phase:** `Phase 02`
- **Feature Plan:** [`07-setstate-bottom-nav-and-cart-tab.md`](./plan/features/07-setstate-bottom-nav-and-cart-tab.md)
- **Added:**
  - `docs/plan/features/07-setstate-bottom-nav-and-cart-tab.md` — Feature 07 plan
- **Changed:**
  - `lib/screens/home_screen.dart` — added `BottomNavigationBar` with Messages & live Cart badges, interactive Cart tab view, and Messages/Account placeholders
  - `docs/plan/README.md` — marked Feature 07 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `feat(setstate): add sticky category tabs and 2-column product grid`
- **Branch:** `01-setstate-initial`
- **Phase:** `Phase 02`
- **Feature Plan:** [`06-setstate-sticky-tabs-and-product-grid.md`](./plan/features/06-setstate-sticky-tabs-and-product-grid.md)
- **Added:**
  - `docs/plan/features/06-setstate-sticky-tabs-and-product-grid.md` — Feature 06 plan
- **Changed:**
  - `lib/screens/home_screen.dart` — added pinned `SliverPersistentHeader` category tabs, category filtering, and 2-column `SliverGrid` product cards with Heart & `+` controls
  - `docs/plan/README.md` — marked Feature 06 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `feat(setstate): add trust strip, quick categories, vouchers, and flash deals`
- **Branch:** `01-setstate-initial`
- **Phase:** `Phase 02`
- **Feature Plan:** [`05-setstate-trust-quick-categories-vouchers.md`](./plan/features/05-setstate-trust-quick-categories-vouchers.md)
- **Added:**
  - `docs/plan/features/05-setstate-trust-quick-categories-vouchers.md` — Feature 05 plan
- **Changed:**
  - `lib/screens/home_screen.dart` — added static Trust Strip, Quick Categories row, Voucher Center (`Collect All` + individual toggle), and Daily Shera Deals strip
  - `docs/plan/README.md` — marked Feature 05 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `feat(setstate): add HomeScreen StatefulWidget shell with SliverAppBar and banner`
- **Branch:** `01-setstate-initial`
- **Phase:** `Phase 02`
- **Feature Plan:** [`04-setstate-home-shell-and-banner.md`](./plan/features/04-setstate-home-shell-and-banner.md)
- **Added:**
  - `lib/screens/home_screen.dart` — monolithic `HomeScreen` `StatefulWidget` with pinned `SliverAppBar`, search bar, and manual `PageView` banner carousel (`1/5`)
  - `docs/plan/features/04-setstate-home-shell-and-banner.md` — Feature 04 plan
- **Changed:**
  - `lib/main.dart` — pointed `MaterialApp` to `EcomDemoApp` and `HomeScreen`
  - `test/widget_test.dart` — updated smoke test for `EcomDemoApp`
  - `docs/plan/README.md` — marked Feature 04 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `feat(data): add synchronous offline dummy JSON dataset with 14 products`
- **Branch:** `main`
- **Phase:** `Phase 01`
- **Feature Plan:** [`03-dummy-json-dataset.md`](./plan/features/03-dummy-json-dataset.md)
- **Added:**
  - `lib/data/dummy_data.dart` — synchronous JSON dataset with 5 banners, 8 quick categories, 2 vouchers, 4 tabs, and 14 products (`p1`–`p4` matching demo guide first)
  - `docs/plan/features/03-dummy-json-dataset.md` — Feature 03 plan
- **Changed:**
  - `docs/plan/README.md` — marked Feature 03 and Phase 01 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `feat(models): add Daraz-inspired theme and immutable home models`
- **Branch:** `main`
- **Phase:** `Phase 01`
- **Feature Plan:** [`02-theme-and-models.md`](./plan/features/02-theme-and-models.md)
- **Added:**
  - `lib/theme/app_theme.dart` — Daraz-inspired `AppColors` palette and Material 3 `AppTheme.lightTheme`
  - `lib/models/home_models.dart` — immutable `BannerItem`, `QuickCategory`, `VoucherItem`, `Product`, `HomeData`, plus offline hex/icon helpers
  - `docs/plan/features/02-theme-and-models.md` — Feature 02 plan
- **Changed:**
  - `docs/plan/README.md` — marked Feature 02 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `chore(scaffold): initialize Flutter mobile project with provider dependency`
- **Branch:** `main`
- **Phase:** `Phase 01`
- **Feature Plan:** [`01-flutter-scaffold.md`](./plan/features/01-flutter-scaffold.md)
- **Added:**
  - `pubspec.yaml` — Flutter mobile (`ios`, `android`) project config with `provider: ^6.1.2`
  - `lib/main.dart`, `test/widget_test.dart`, `analysis_options.yaml`, `.gitignore`, `android/`, `ios/` — standard Flutter mobile scaffold
  - `docs/plan/features/01-flutter-scaffold.md` — Feature 01 plan
- **Changed:**
  - `docs/plan/README.md` — marked Feature 01 as `Done`
- **Verification:** `flutter analyze` (0 issues), `flutter test` (1/1 passed)

### [2026-11-29] `docs(plan): initialize phase-wise implementation plans and changelog`
- **Branch:** `main`
- **Phase:** `Phase 00`
- **Feature Plan:** Phase Master Plans
- **Added:**
  - `docs/CHANGELOG.md` — standardized Keep-a-Changelog tracking file
  - `docs/plan/README.md` — master roadmap and feature status tracker
  - `docs/plan/phase-01-foundation-and-scaffolding.md` — Phase 1 plan (`main`)
  - `docs/plan/phase-02-setstate-initial.md` — Phase 2 plan (`01-setstate-initial`)
  - `docs/plan/phase-03-provider-optimized.md` — Phase 3 plan (`02-provider-optimized`)
  - `docs/plan/phase-04-verification-and-demo-readiness.md` — Phase 4 audit and demo readiness plan
- **Changed:**
  - None
- **Verification:** N/A — planning & docs bootstrap
