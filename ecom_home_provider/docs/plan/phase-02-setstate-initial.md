# Phase 02: Monolithic `setState` Baseline (`01-setstate-initial`)

## Objective
Branch `01-setstate-initial` from `main` and implement the entire Daraz-inspired e-commerce home experience inside a single `HomeScreen extends StatefulWidget` with `debugPrint()` traps proving full-tree rebuild cascades on every small interaction.

## Features in This Phase
1. **Feature 04** (`04-setstate-home-shell-and-banner.md`): `HomeScreen` shell, `SliverAppBar(pinned: true)`, UI-only search bar, manual-swipe `PageView` banner (`1/5` pill).
2. **Feature 05** (`05-setstate-trust-quick-categories-vouchers.md`): Static Trust Strip, Quick Categories row, Voucher Box (`Collect All` / individual tap), and Daily Shera Deals strip.
3. **Feature 06** (`06-setstate-sticky-tabs-and-product-grid.md`): Pinned `SliverPersistentHeader` category tabs + 2-column `SliverGrid` (`mainAxisExtent: 284`) with Heart & `+` buttons.
4. **Feature 07** (`07-setstate-bottom-nav-and-cart-tab.md`): `BottomNavigationBar` (`Home`, `Messages`, `Cart` badge, `Account`) + functional Cart tab (`+/-` qty & total `৳`).
5. **Feature 08** (`08-setstate-rebuild-tests.md`): `test/setstate_rebuilds_test.dart` proving zero overflow at `390x844` and confirming full-screen rebuild logs on a single Heart tap.

## Exit Criteria
- `flutter analyze` passes with 0 issues.
- `flutter test` passes `test/setstate_rebuilds_test.dart`.
- All 5 feature commits landed cleanly on `01-setstate-initial`.
