# Feature 07: Bottom Navigation Bar & Lightweight Cart / Placeholder Tabs

- **Phase:** `Phase 02`
- **Branch:** `01-setstate-initial`
- **Commit:** `feat(setstate): add bottom navigation bar and cart tab view`

## Goal
Add `BottomNavigationBar` (`Home`, `Messages`, `Cart` with live item count / `99+` badge, `Account`), a functional `Cart` tab showing added items with `+/-` controls and total `৳`, and minimal `Messages`/`Account` placeholder tabs inside `_HomeScreenState`.

## Files
- `lib/screens/home_screen.dart` — adds `_bottomNavIndex`, `_totalCartItems`, `_buildBottomNavBar()`, `_buildCartTab()`, `_buildPlaceholderTab()`

## Acceptance Criteria
- Cart badge renders live count (`1`, `2`, ..., `99+`) and logs `🔴 Rebuilt BottomNavBar` on every `setState()`.
- Switching to `Cart` displays added products with `+/-` controls and total `৳`.
- `flutter analyze` reports 0 issues and `flutter test` passes.
