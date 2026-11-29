# Master Implementation Plan: E-Commerce Home (`setState` vs. `Provider`)

This directory tracks the phase-wise and feature-by-feature agentic development plan for the Class 03 Live Demo (`setState` vs. `Provider`).

## Phase Plans

| Phase | Branch | Title | Plan File | Status |
| :--- | :--- | :--- | :--- | :--- |
| Phase 01 | `main` | Foundation & Scaffolding | [`phase-01-foundation-and-scaffolding.md`](./phase-01-foundation-and-scaffolding.md) | Done |
| Phase 02 | `01-setstate-initial` | Monolithic `setState` Baseline | [`phase-02-setstate-initial.md`](./phase-02-setstate-initial.md) | Done |
| Phase 03 | `02-provider-optimized` | Surgical `Provider` Refactor | [`phase-03-provider-optimized.md`](./phase-03-provider-optimized.md) | Pending |
| Phase 04 | `02-provider-optimized` → `01-setstate-initial` | Verification & Demo Readiness | [`phase-04-verification-and-demo-readiness.md`](./phase-04-verification-and-demo-readiness.md) | Pending |

---

## Feature Plans Tracker

| # | Branch | Feature Plan | Commit Scope | Status |
| :- | :--- | :--- | :--- | :--- |
| 01 | `main` | [`01-flutter-scaffold.md`](./features/01-flutter-scaffold.md) | `chore(scaffold)` | Done |
| 02 | `main` | [`02-theme-and-models.md`](./features/02-theme-and-models.md) | `feat(models)` | Done |
| 03 | `main` | [`03-dummy-json-dataset.md`](./features/03-dummy-json-dataset.md) | `feat(data)` | Done |
| 04 | `01-setstate-initial` | [`04-setstate-home-shell-and-banner.md`](./features/04-setstate-home-shell-and-banner.md) | `feat(setstate)` | Done |
| 05 | `01-setstate-initial` | [`05-setstate-trust-quick-categories-vouchers.md`](./features/05-setstate-trust-quick-categories-vouchers.md) | `feat(setstate)` | Done |
| 06 | `01-setstate-initial` | [`06-setstate-sticky-tabs-and-product-grid.md`](./features/06-setstate-sticky-tabs-and-product-grid.md) | `feat(setstate)` | Done |
| 07 | `01-setstate-initial` | [`07-setstate-bottom-nav-and-cart-tab.md`](./features/07-setstate-bottom-nav-and-cart-tab.md) | `feat(setstate)` | Done |
| 08 | `01-setstate-initial` | [`08-setstate-rebuild-tests.md`](./features/08-setstate-rebuild-tests.md) | `test(setstate)` | Done |
| 09 | `02-provider-optimized` | [`09-provider-layer-and-multiprovider.md`](./features/09-provider-layer-and-multiprovider.md) | `feat(provider)` | Pending |
| 10 | `02-provider-optimized` | [`10-provider-banner-trust-quick-categories.md`](./features/10-provider-banner-trust-quick-categories.md) | `refactor(provider)` | Pending |
| 11 | `02-provider-optimized` | [`11-provider-vouchers-and-flash-deals.md`](./features/11-provider-vouchers-and-flash-deals.md) | `refactor(provider)` | Pending |
| 12 | `02-provider-optimized` | [`12-provider-sticky-tabs-grid-and-product-card.md`](./features/12-provider-sticky-tabs-grid-and-product-card.md) | `refactor(provider)` | Pending |
| 13 | `02-provider-optimized` | [`13-provider-bottom-nav-and-shared-tabs.md`](./features/13-provider-bottom-nav-and-shared-tabs.md) | `refactor(provider)` | Pending |
| 14 | `02-provider-optimized` | [`14-provider-surgical-rebuild-tests.md`](./features/14-provider-surgical-rebuild-tests.md) | `test(provider)` | Pending |

---

## Agentic Micro-Loop Rules
1. Author `docs/plan/features/XX-<slug>.md` before writing code.
2. Implement only the scoped feature slice.
3. Run `flutter analyze` and `flutter test` until green.
4. Update `docs/plan/README.md` status (`Done`) and prepend a standardized entry to [`docs/CHANGELOG.md`](../CHANGELOG.md).
5. Commit atomically using Conventional Commits.
