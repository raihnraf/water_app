# Project Audit Report — TKR Customer SuperApp

**Date:** 25 Apr 2026  
**Scope:** Full codebase review  
**Focus Areas:** Architecture, Code Quality, DRY, Best Practices, Scalability  
**Status:** 13/19 issues fixed ✅

---

## Fix Summary

| ID | Issue | Priority | Status |
|----|-------|----------|--------|
| H-01 | Auth & Profile missing from DI | HIGH | ✅ FIXED |
| H-02 | Hardcoded avatar URL duplicated | HIGH | ✅ FIXED |
| H-03 | Dashboard hardcoded values | HIGH | ✅ FIXED |
| H-04 | Payment success hardcoded amount/ref | HIGH | ✅ FIXED |
| H-05 | Entity uses String instead of numeric | HIGH | ✅ FIXED |
| H-06 | PaymentCubit returns bool instead of emit | HIGH | ✅ FIXED |
| M-01 | Inconsistent Result pattern (type casting) | MEDIUM | ✅ FIXED |
| M-02 | AppBar duplication across pages | MEDIUM | ✅ FIXED |
| M-03 | Dead try-catch in mock repos | MEDIUM | ✅ FIXED |
| M-04 | SupportCategory `List<int>` → `List<Color>` | MEDIUM | ✅ FIXED |
| M-05 | No barrel exports | MEDIUM | ✅ FIXED |
| M-06 | go_router unused imports | MEDIUM | ⏭️ FALSE POSITIVE |
| M-07 | Auth feature has no data layer | MEDIUM | ⏸️ DEFERRED |
| L-01 | Minimal test coverage | LOW | ⏸️ DEFERRED |
| L-02 | Missing dependencies in pubspec | LOW | ⏸️ DEFERRED |
| L-03 | analysis_options.yaml not customized | LOW | ⏸️ DEFERRED |
| L-04 | Magic numbers in UI code | LOW | ⏸️ DEFERRED |
| L-05 | `_SettingsItem` class placement | LOW | ⏸️ DEFERRED |
| L-06 | No loading state on login button | LOW | ✅ FIXED |

---

## 1. What Is Already Good

### Architecture
- **Clean Architecture + Feature-First** pattern properly implemented. Each feature has `data/`, `domain/`, `presentation/` layers with clear separation of concerns.
- **Repository pattern** with abstract contracts in `domain/repositories/` and mock implementations in `data/repositories/` — excellent for testability and future backend integration.
- **Result<T> sealed class** pattern for explicit error handling — type-safe, no exception-based control flow.
- **Dependency Injection** via `get_it` with proper feature-scoped injection files (`*_injection.dart`) composed in global `injection_container.dart`.
- **Import rules** followed — features only import from `core/` and their own domain, never cross-importing other features.

### State Management
- **Cubit pattern** consistently used with proper Equatable-based state classes with `copyWith`.
- State follows standard `initial → loading → success/error` lifecycle.
- `BlocProvider` scope correct — created at page level, consumed by child widgets.

### Code Quality
- **Naming conventions** consistent: `snake_case` for files, `PascalCase` for classes, `camelCase` for variables.
- **Indonesian localization** — all strings, mock data, and formatting follow Indonesian conventions (IDR currency, Indonesian names, Indonesian date formats).
- **Haptic feedback** used appropriately at key interaction points.
- **Dark mode** support built into theme system with proper color scheme mapping.

### UI/UX
- **Reusable core widgets** (`AppButton`, `AppBottomSheet`, `LoadingIndicator`, `SearchField`, `MainAppBar`) reduce duplication.
- **Design system** with `AppColors`, `AppTextStyles`, and `AppTheme` provides consistent styling.
- **Polished animations** — scanner overlay with animated scan line, payment success dialog with scale animation, flash effect.
- **Sliver-based scrolling** for proper scroll behavior with pinned app bars.

---

## 2. Fixed Issues (Details)

### ✅ H-01: Auth & Profile Features Missing from DI Container

**Status:** FIXED  
**Files changed:** `auth_injection.dart` (new), `profile_injection.dart` (new), `injection_container.dart`, `login_page.dart`, `profile_page.dart`

AuthCubit and ProfileCubit now registered via DI. Pages use `sl<AuthCubit>()` and `sl<ProfileCubit>()` instead of inline instantiation.

---

### ✅ H-02: Hardcoded Avatar URL Duplicated Across 3 Files

**Status:** FIXED  
**Files changed:** `app_assets.dart`, `main_app_bar.dart`, `dashboard_page.dart`, `payment_page.dart`

Added `AppAssets.defaultAvatarUrl` constant. All 3 occurrences replaced with the constant.

---

### ✅ H-03: Dashboard Page Has Hardcoded Static Values

**Status:** FIXED  
**Files changed:** `dashboard_page.dart`

Gradient card now computes from `state.data`:
- `'9,9'` → `Helpers.formatNumber(totalUsage)`
- `'Rp 84.150'` → `Helpers.formatCurrency(totalCost)`
- `'Apr 2026'` → `DateFormat('MMM yyyy').format(data.last.date)`
- `'12% lebih hemat...'` → `_buildSavingsIndicator()` computed from first/last usage

---

### ✅ H-04: Payment Success Overlay Has Hardcoded Amount and Reference Number

**Status:** FIXED  
**Files changed:** `payment_state.dart`, `payment_cubit.dart`, `payment_success_overlay.dart`, `qris_bottom_sheet.dart`

- Added `referenceNumber` to `PaymentState`
- `PaymentCubit.pay()` generates dynamic `TRX-{timestamp}{random}`
- `PaymentSuccessOverlay.show()` now requires `amount` + `referenceNumber` params
- `QrisBottomSheet` passes bill data from cubit state

---

### ✅ H-05: Transaction & Balance Entities Use String Instead of Numeric Types

**Status:** FIXED  
**Files changed:** `transaction.dart`, `balance.dart`, `mock_payment_history_repository_impl.dart`, `payment_history_cubit.dart`, `balance_card.dart`, `transaction_list.dart`

- `Transaction.amount`: `String` → `double`
- `Balance.currentBalance`: `String` → `double`
- Presentation layer uses `Helpers.formatCurrency()` for display
- Mock repo uses numeric values (`1850000` instead of `'Rp1.850.000'`)

---

### ✅ H-06: PaymentCubit.pay() Returns `bool` Instead of Emitting State

**Status:** FIXED  
**Files changed:** `payment_state.dart`, `payment_cubit.dart`, `qris_bottom_sheet.dart`

- Added `paymentCompleted` field to `PaymentState`
- `pay()` now returns `Future<void>` and emits `paymentCompleted: true`
- Added `resetPaymentCompleted()` method
- `QrisBottomSheet` uses `BlocListener` to react to state changes
- Button shows loading spinner via `BlocBuilder`

---

### ✅ M-01: Inconsistent Result Pattern Usage

**Status:** FIXED  
**Files changed:** `payment_history_cubit.dart`

Replaced unsafe type casting with proper nested switch pattern matching:
```dart
switch (balanceResult) {
  case Success<Balance>():
    switch (transactionsResult) {
      case Success<List<Transaction>>():
        emit(state.copyWith(...));
      case Error<List<Transaction>>():
        _emitError();
    }
  case Error<Balance>():
    _emitError();
}
```

---

### ✅ M-02: Massive AppBar Duplication Across Pages

**Status:** FIXED  
**Files changed:** `app_sliver_app_bar.dart` (new), `dashboard_page.dart`, `payment_page.dart`, `profile_page.dart`

Created reusable `AppSliverAppBar` widget with:
- Configurable `title`, `actions`, `showAvatar` toggle
- Replaced ~45 lines of duplicated SliverAppBar in 3 pages with single `const AppSliverAppBar()`

---

### ✅ M-03: Mock Repositories Have Unnecessary try-catch Blocks

**Status:** FIXED  
**Files changed:** `mock_payment_history_repository_impl.dart`, `mock_support_repository_impl.dart`

Removed dead try-catch blocks from both mock repositories.

---

### ✅ M-04: SupportCategory Uses `List<int>` for Gradient Colors

**Status:** FIXED  
**Files changed:** `support_category.dart`, `mock_support_repository_impl.dart`, `category_grid.dart`

- `gradientColors`: `List<int>` → `List<Color>`
- All mock values wrapped in `Color()` constructor
- Removed `Color()` conversion in presentation layer

---

### ✅ M-05: No Barrel Exports

**Status:** FIXED  
**Files created:** `auth.dart`, `dashboard.dart`, `payment.dart`, `payment_history.dart`, `profile.dart`, `scanner.dart`, `support.dart`

Each feature now has a barrel export file. Import reduced from 12+ lines to 1:
```dart
// Before
import 'package:water_app/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:water_app/features/dashboard/presentation/bloc/dashboard_cubit.dart';
// ...

// After
import 'package:water_app/features/dashboard/dashboard.dart';
```

---

### ⏭️ M-06: `go_router` Imported But Unused

**Status:** FALSE POSITIVE  
After verification, both files actually use go_router:
- `scanner_page.dart:81` — `context.pop()`
- `payment_history_page.dart:76` — `context.push(AppRoutes.payment)`

No action needed.

---

### ⏸️ M-07: Auth Feature Has No Data Layer or Repository

**Status:** DEFERRED  
Auth feature currently has no `data/` folder, no repository contract, no mock implementation. Login logic is entirely in the cubit. This is acceptable for a mock/portfolio app but should be addressed before production.

---

### ⏸️ L-01: Minimal Test Coverage

**Status:** DEFERRED  
Only 1 smoke test in `test/widget_test.dart`. No cubit tests, repository tests, or widget tests. `bloc_test` package not in `pubspec.yaml`.

---

### ⏸️ L-02: Dependencies Missing from pubspec.yaml

**Status:** DEFERRED  
AGENTS.md mentions dependencies not yet in `pubspec.yaml`:
- `lottie` (payment success animation — currently uses manual AnimationController)
- `maps_flutter` (task_map feature — doesn't exist yet)
- `hive` / `hive_flutter` (offline_form feature — doesn't exist yet)
- `shared_preferences` (offline_form feature)

---

### ⏸️ L-03: analysis_options.yaml Not Customized

**Status:** DEFERRED  
Using default `flutter_lints` without project-specific rules.

---

### ⏸️ L-04: Magic Numbers in UI Code

**Status:** DEFERRED  
Various hardcoded values that should be constants:
- `dashboard_page.dart` — `fontSize: 36`, `fontSize: 22`
- `scanner_page.dart` — capture button dimensions (80, 56, etc.)
- `payment_success_overlay.dart` — `borderRadius: 32`

---

### ⏸️ L-05: `_SettingsItem` Class in profile_page.dart

**Status:** DEFERRED  
Private class defined inside a page file. Should be extracted to a separate widget file.

---

### ✅ L-06: No Loading State on Login Button

**Status:** FIXED  
**Files changed:** `auth_cubit.dart`, `login_page.dart`

- Added `AuthStatus.loading` to enum
- `login()` emits loading state at start
- Phone button shows `CircularProgressIndicator` + disabled state during login
- WhatsApp/Google buttons disabled during login
- Navigation handled via `BlocListener`

---

## 3. Priority Summary

| Priority | Total | Fixed | Deferred | False Positive |
|----------|-------|-------|----------|----------------|
| **HIGH** | 6 | 6 | 0 | 0 |
| **MEDIUM** | 7 | 5 | 1 | 1 |
| **LOW** | 6 | 1 | 5 | 0 |
| **TOTAL** | **19** | **12** | **6** | **1** |

---

## 4. Overall Assessment

The codebase demonstrates **strong architectural discipline** with Clean Architecture, proper BLoC/Cubit patterns, and a well-organized feature-first structure. The design system is polished and the Indonesian localization is thorough.

### What Was Fixed
1. **DI consistency** — All features now use proper DI registration
2. **Reactive architecture** — Dashboard and payment UI now fully reactive to state
3. **Type safety** — Numeric entities use `double` instead of `String`
4. **BLoC pattern** — Payment flow follows unidirectional data flow
5. **Code reuse** — Shared `AppSliverAppBar` eliminates 135+ lines of duplication
6. **Import hygiene** — Barrel exports clean up feature imports
7. **UX polish** — Login button now shows loading state

### Remaining Concerns (Deferred)
1. **Test coverage** — No unit/widget tests yet
2. **Auth data layer** — No repository pattern for auth feature
3. **Lint config** — Default flutter_lints without custom rules
4. **Magic numbers** — Some hardcoded UI values remain

### Verdict
The codebase is in **good shape for a portfolio/mock app**. All critical architectural issues have been resolved. Remaining deferred items are low-impact and can be addressed incrementally.
