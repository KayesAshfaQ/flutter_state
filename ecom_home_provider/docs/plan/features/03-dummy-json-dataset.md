# Feature 03: Offline Dummy JSON Dataset

- **Phase:** `Phase 01`
- **Branch:** `main`
- **Commit:** `feat(data): add synchronous offline dummy JSON dataset with 14 products`

## Goal
Provide a deterministic, synchronous, zero-network mock JSON dataset (`dummyHomeJson` + `loadDummyHomeData()`) containing enough items for `CustomScrollView` slivers to collapse and pin headers while preserving the exact demo products (`p1`–`p4`) first.

## Files
- `lib/data/dummy_data.dart` — raw JSON string + `loadDummyHomeData()` via `jsonDecode`

## Dataset Scope
- **5 Banners:** `b1`–`b5` (supports `1/5` indicator)
- **8 Quick Categories:** `Coins`, `Sale Live`, `Low Price`, `Official Mobile`, `Free Delivery`, `Flash Deals`, `Beauty`, `Fashion`
- **2 Vouchers:** `7% OFF Voucher Max`, `৳90 OFF Free Shipping`
- **4 Filter Tabs:** `For You`, `Mega Deals`, `Voucher Max`, `Fast Delivery`
- **14 Products:** `p1`–`p4` from demo guide first, plus `p5`–`p14` distributed across categories (5 marked `isFlashDeal: true`).

## Acceptance Criteria
- `loadDummyHomeData()` parses cleanly into `HomeData` without async boilerplate.
- `flutter analyze` passes with 0 issues.
