# Phase 03: Surgical `Provider` Refactor (`02-provider-optimized`)

## Objective
Branch `02-provider-optimized` from `01-setstate-initial` and refactor `HomeScreen` into a pure `StatelessWidget` powered by `MultiProvider`, `ChangeNotifier`, `Selector`, `Consumer`, and `context.read`—preserving 1:1 visual parity while achieving surgical rebuild isolation.

## Features in This Phase
1. **Feature 09** (`09-provider-layer-and-multiprovider.md`): `HomeProvider`, `VoucherProvider`, `CartProvider`, and `MultiProvider` in `lib/main.dart`.
2. **Feature 10** (`10-provider-banner-trust-quick-categories.md`): `BannerCarousel` (`Selector<HomeProvider, int>` on pill only), `const TrustStrip`, `const QuickCategoriesRow`.
3. **Feature 11** (`11-provider-vouchers-and-flash-deals.md`): `VoucherSection` (`Consumer<VoucherProvider>` + Daily Shera Deals `context.read<CartProvider>()`).
4. **Feature 12** (`12-provider-sticky-tabs-grid-and-product-card.md`): `CategoryTabs`, `ProductGridSliver` (cached immutable `filteredProducts`), `ProductCard` (`Selector<HomeProvider, bool>` on Heart only + `context.read<CartProvider>()` on `+`).
5. **Feature 13** (`13-provider-bottom-nav-and-shared-tabs.md`): Surgical `BottomNavBar`, `CartTabView`, `MessagesTabView`/`AccountTabView`, and `StatelessWidget` `HomeScreen` (active-tab switch + `PageStorageKey`).
6. **Feature 14** (`14-provider-surgical-rebuild-tests.md`): `test/provider_optimization_test.dart` asserting exact rebuild isolation for every demo action.

## Exit Criteria
- `flutter analyze` passes with 0 issues.
- `flutter test` passes `test/provider_optimization_test.dart`.
- All 6 feature commits landed cleanly on `02-provider-optimized`.
