# Feature 02: Daraz-Inspired Theme & Immutable Domain Models

- **Phase:** `Phase 01`
- **Branch:** `main`
- **Commit:** `feat(models): add Daraz-inspired theme and immutable home models`

## Goal
Define the Daraz-inspired visual palette and Material 3 theme alongside immutable domain models (`BannerItem`, `QuickCategory`, `VoucherItem`, `Product`, `HomeData`) and pure offline icon/color mapping helpers.

## Files
- `lib/theme/app_theme.dart` — `AppColors` and `AppTheme.lightTheme`
- `lib/models/home_models.dart` — immutable `const` domain models + `fromJson` + `colorFromHex` / `iconFromName`

## Design Notes
- `Product` intentionally excludes any mutable `isFavorite` flag so favorites can live cleanly in a `Set<String>` in both `setState` and `HomeProvider`.
- All visuals are 100% offline-safe using hex colors and Material `IconData`.

## Acceptance Criteria
- `flutter analyze` passes with 0 issues.
- Models support JSON deserialization for banners, quick categories, vouchers, category tabs, and products.
