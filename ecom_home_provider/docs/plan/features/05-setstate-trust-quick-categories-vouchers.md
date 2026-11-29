# Feature 05: Trust Strip, Quick Categories, Vouchers & Daily Shera Deals

- **Phase:** `Phase 02`
- **Branch:** `01-setstate-initial`
- **Commit:** `feat(setstate): add trust strip, quick categories, vouchers, and flash deals`

## Goal
Add the static Trust Strip, horizontal Quick Categories row, interactive Voucher Box (`Collect All` / individual tap), and horizontal Daily Shera Deals strip inside the monolithic `HomeScreen` `StatefulWidget`, complete with `debugPrint()` traps showing even static segments rebuilding on every `setState()`.

## Files
- `lib/screens/home_screen.dart` — adds Trust Strip, Quick Categories, Voucher Section, and Daily Shera Deals slivers

## Acceptance Criteria
- Trust Strip displays `Safe Payment | Fast Delivery | Free Return` and logs `🔴 Rebuilt Trust Strip (static widget!)` on every rebuild.
- Vouchers support both individual tap (`Key('voucher_v1')`) and `"Collect All"` -> `"Collected ✓"` (`Key('collect_all_vouchers')`).
- Daily Shera Deals strip displays static `02:14:55` countdown pill and quick `+` add-to-cart buttons.
- `flutter analyze` reports 0 issues and `flutter test` passes.
