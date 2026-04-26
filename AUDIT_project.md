# Water App — Codebase Audit

**Date:** 2026-04-25
**Scope:** Full codebase review (architecture, code quality, DRY, Flutter best practices, scalability)

---

## What Is Already Good

### Architecture & Structure
- **Feature-first folder structure** is well-applied: `lib/features/{feature}/{data|domain|presentation}` is clean and standard for scalable Flutter apps.
- **Clean Architecture boundaries** are respected — domain layer has no dependency on data or presentation. Entities are pure Dart, repositories are abstract in domain.
- **Sealed `Result<T>` type** (`core/utils/result.dart`) is excellent. Pattern-matching in cubits is clean and exhaustive.
- **GetIt DI** with per-feature injection modules (`dashboard_injection.dart`, etc.) keeps registration modular and testable.
- **GoRouter with StatefulShellRoute** for bottom nav preserves state across tabs — correctly implemented.
- **Domain layer purity** — no Flutter/framework imports in entities or repository interfaces. `Bill`, `UsageData`, `ScanResult` use raw types (`double`, `DateTime`).

### Design System
- **Material 3 theming** is thorough — both light and dark themes, full `ColorScheme` mapping.
- **Centralized constants** (`AppColors`, `AppStrings`, `AppTextStyles`, `AppAssets`) prevent magic values throughout the codebase.
- **Google Fonts** (Manrope for headings, Inter for body) is a professional typographic choice.
- **Reusable base widgets** (`AppButton`, `AppBottomSheet`, `LoadingIndicator`, `SearchField`, `MainAppBar`) exist in `core/widgets/`.
- **BuildContext extensions** (`core/utils/extensions.dart`) for `theme`, `colors`, `textTheme` — convenient shorthand.

### State Management
- **Cubit (flutter_bloc)** is the right choice for this app's complexity — not over-engineered with full Bloc events.
- States use `Equatable` and `copyWith` consistently.
- Cubits depend on abstract repositories (where they exist), enabling testability.
- **BlocProvider → private _View** pattern at page boundaries is clean and standard.

### Presentation
- Good use of `SliverAppBar` + `CustomScrollView` for scrollable content with pinned headers.
- `DashboardCubit.changeFilter` short-circuits when same filter is selected — good.

---

## What Is Problematic

### 1. No Auth Route Guard — Users Can Deep-Link into Protected Routes [HIGH]

**File:** `routing/app_router.dart`

There is zero auth protection. `initialLocation` is `/login`, but anyone can navigate directly to `/dashboard` or any other route. GoRouter has no `redirect` callback.

**Fix:**
```dart
static final router = GoRouter(
  initialLocation: AppRoutes.login,
  redirect: (context, state) {
    final authCubit = sl<AuthCubit>(); // after fixing #2
    final isAuth = authCubit.state.status == AuthStatus.authenticated;
    final isLoginRoute = state.matchedLocation == AppRoutes.login;
    if (!isAuth && !isLoginRoute) return AppRoutes.login;
    if (isAuth && isLoginRoute) return AppRoutes.dashboard;
    return null;
  },
  // ...
);
```

**Why:** Without this, backend integration is meaningless — any user can skip login.

---

### 2. AuthCubit and ProfileCubit Not in DI — No Repository Abstraction [HIGH]

**Files:** `auth_cubit.dart:30-31`, `profile_cubit.dart:34-35`, `injection_container.dart`

`AuthCubit()` is constructed inline at `login_page.dart:18` with no repository. `ProfileCubit()` is constructed the same way. Both hardcode user data directly inside the cubit.

Meanwhile, every other feature follows the pattern: repository interface → mock impl → DI registration → cubit receives repository via `sl()`.

**Fix:** Create `auth_injection.dart` and `profile_injection.dart`:
```dart
// auth_injection.dart
void initAuthFeature() {
  final sl = GetIt.instance;
  sl.registerLazySingleton<AuthRepository>(() => MockAuthRepositoryImpl());
  sl.registerFactory(() => AuthCubit(sl()));
}
```

And `AuthCubit` should depend on `AuthRepository`, not hardcode data.

**Why:** This is the single biggest blocker for connecting a real backend. Auth and profile are the most critical features to have testable.

---

### 3. `copyWith` Bug — Cannot Set Fields Back to `null` [HIGH]

**Files:** `auth_cubit.dart:19-24`, `profile_cubit.dart:22-28`

```dart
// auth_cubit.dart — current copyWith:
AuthState copyWith({AuthStatus? status, User? user}) {
  return AuthState(
    status: status ?? this.status,
    user: user ?? this.user, // ← can never set user to null!
  );
}
```

If you call `state.copyWith(status: AuthStatus.unauthenticated)` the `user` field keeps the old value because `user ?? this.user` falls through. The current `logout()` works around this by constructing `const AuthState(status: ...)` directly, but it's a ticking bomb.

Same bug in `ProfileState.copyWith` with `errorMessage` — calling `copyWith(status: success)` won't clear `errorMessage` from a previous error state.

**Fix:** Use the sentinel pattern:
```dart
AuthState copyWith({
  AuthStatus? status,
  Object? user = _sentinel,
}) {
  return AuthState(
    status: status ?? this.status,
    user: user == _sentinel ? this.user : user as User?,
  );
}
static const _sentinel = Object();
```

**Why:** Any code path that uses `copyWith` to clear the user or errorMessage will silently retain stale data.

---

### 4. Unsafe Type Casting in SupportCubit and PaymentHistoryCubit [HIGH]

**Files:** `support_cubit.dart:17-26`, `payment_history_cubit.dart:17-26`

```dart
// support_cubit.dart — current code:
if (categoriesResult is Error || ticketsResult is Error) {
  emit(state.copyWith(status: SupportStatus.error, ...));
  return;
}
final categories = (categoriesResult as Success).data; // ← unsafe
final tickets = (ticketsResult as Success).data;        // ← unsafe
```

If only one of the two calls fails, the early return catches it. But the `as Success` casts are unnecessary and fragile — any future refactor that changes the control flow would cause a runtime crash.

**Fix:** Pattern match each independently:
```dart
final categories = switch (categoriesResult) {
  Success(:final data) => data,
  Error() => <SupportCategory>[],
};
final tickets = switch (ticketsResult) {
  Success(:final data) => data,
  Error() => <SupportTicket>[],
};
```

**Why:** The current code works in happy-path testing but is fragile under partial failures or future refactors.

---

### 5. Zero Test Coverage [HIGH]

**File:** `test/widget_test.dart` — only the default Flutter counter test.

The `mocktail` dependency exists in `pubspec.yaml` but is unused. No cubit tests, no repository tests, no widget tests.

**Fix:** Start with cubit unit tests — highest value, lowest effort:
```dart
// Example: test for DashboardCubit
class MockDashboardRepository extends Mock implements DashboardRepository {}

void main() {
  late DashboardCubit cubit;
  late MockDashboardRepository repo;

  setUp(() {
    repo = MockDashboardRepository();
    cubit = DashboardCubit(repo);
  });

  blocTest<DashboardCubit, DashboardState>(
    'emits loading then success when loadData succeeds',
    build: () => cubit,
    setUp: () {
      when(() => repo.getMonthlyUsage()).thenAnswer(
        (_) async => Success([UsageData(date: DateTime(2026, 4, 1), usage: 30, cost: 255000)]),
      );
    },
    act: (cubit) => cubit.loadData(),
    expect: () => [
      DashboardState(isLoading: true),
      DashboardState(isLoading: false, data: [UsageData(...)]),
    ],
  );
}
```

**Why:** Without tests, any refactor (including fixes in this audit) risks breaking behavior silently.

---

### 6. User/UserProfile Entity Duplication [MEDIUM]

**Files:** `features/auth/domain/entities/user.dart`, `features/profile/domain/entities/user_profile.dart`

`UserProfile` duplicates every field from `User` (`id`, `name`, `email`, `phone`, `photoUrl`, `isVerified`) and adds `customerNumber`, `address`, `lastBillAmount`, `lastBillPeriod`.

Even worse: `AuthCubit` creates `User(name: 'Rina Wulandari')` and `ProfileCubit` creates `UserProfile(name: 'Rini Wulandari')` — different names for the same user.

**Fix:** Have `UserProfile` compose `User`:
```dart
class UserProfile extends Equatable {
  final User user;
  final String customerNumber;
  final String address;
  final String? lastBillAmount;
  final String? lastBillPeriod;

  String get name => user.name;
  String get email => user.email;
  // ...
}
```

**Why:** Two sources of truth for the same user will diverge, especially after backend integration.

---

### 7. `Balance` and `Transaction` Entities Store Formatted Strings [MEDIUM]

**Files:** `features/payment_history/domain/entities/balance.dart`, `features/payment_history/domain/entities/transaction.dart`

```dart
// balance.dart — current:
final String currentBalance; // "Rp1.850.000"
final String dueDate;        // "Jatuh tempo 15 Okt"

// transaction.dart — current:
final String status; // 'unpaid' | 'paid' | 'received'
final String amount; // "Rp1.850.000"
final String iconName; // 'receipt_long'
```

Compare to `Bill` entity which correctly uses `double amount` and `DateTime dueDate`. Inconsistent.

**Fix:**
```dart
class Balance extends Equatable {
  final double amount;
  final DateTime dueDate;
  final bool isOverdue;
}

class Transaction extends Equatable {
  final String id;
  final String title;
  final double amount;
  final TransactionStatus status; // enum
  final DateTime date;
  // Remove iconName — move to presentation mapping
}

enum TransactionStatus { unpaid, paid, received }
```

**Why:** You can't sort by amount, calculate totals, or compare dates when they're strings. Formatting belongs in presentation via `Helpers.formatCurrency()`.

---

### 8. Sequential `await` on Independent Calls [MEDIUM]

**Files:** `features/payment_history/presentation/bloc/payment_history_cubit.dart:14-15`, `features/support/presentation/bloc/support_cubit.dart:14-15`

```dart
// Current: 300ms + 500ms = 800ms total
final balanceResult = await _repository.getCurrentBalance();
final transactionsResult = await _repository.getTransactions();

// Fix: max(300ms, 500ms) = 500ms total
final (balanceResult, transactionsResult) = await (
  _repository.getCurrentBalance(),
  _repository.getTransactions(),
).wait;
```

**Why:** These are independent calls — running them concurrently halves the wait time.

---

### 9. `withOpacity()` Creates New Color Objects on Every Build [MEDIUM]

**Instances:** Dozens across the codebase — `app_router.dart:94,98,113`, `app_theme.dart:58,71,75,83,96,108,154,158,167`, and page files.

```dart
// Instead of:
color: AppColors.surface.withOpacity(0.95),

// Define constants:
class AppColors {
  static const Color surface95 = Color(0xF2F9F9FF); // pre-computed
  static const Color primaryContainer08 = Color(0x14003366);
}
```

**Why:** `withOpacity()` returns a new `Color` on every call. Inside `build()` methods this creates GC pressure at 60fps.

---

### 10. Massive Page Files — Violation of Single Responsibility [MEDIUM]

**Files:**
- `dashboard_page.dart` — 548 lines (6 private widget classes)
- `payment_page.dart` — 393 lines (4 private widgets)
- `scanner_page.dart` — 362 lines (3 private widgets)
- `profile_page.dart` — 365 lines (4 private widgets)

**Fix:** Extract private widgets (`_StatsRow`, `_AverageDailyCard`, `_BillSummaryCard`, etc.) into `presentation/widgets/`.

---

### 11. Hardcoded Strings Not in `AppStrings` [MEDIUM]

**Instances:**
- `dashboard_page.dart` — `'Apr 2026'`, `'9,9'`, `'Rp 84.150'`, `'12% lebih hemat vs bulan lalu'`, `'Hari Dipantau'`
- `usage_chart.dart` — `'Tren Konsumsi'`, `'Pemakaian per bulan (2026)'`, `'Pemakaian'`
- `payment_history_page.dart` — `'Okt 2026'`
- `payment_success_overlay.dart` — `'Rp 452.500'`, `'TRX-88291002'`
- `auth_cubit.dart` — `'USR-001'`, `'Rina Wulandari'`, `'rina.wulandari@email.co.id'`
- `profile_cubit.dart` — `'Rini Wulandari'`, `'Jl. Merdeka No. 45, Bandung'`
- `support_cubit.dart` — `'Gagal memuat data bantuan'`
- `payment_history_cubit.dart` — `'Gagal memuat riwayat pembayaran'`

**Why:** Breaks centralized string pattern. Harder to localize or update.

---

### 12. DRY Violation: `_getIcon()` Helper Duplicated [MEDIUM]

**Files:**
- `features/support/presentation/widgets/category_grid.dart:96-108`
- `features/payment_history/presentation/widgets/transaction_list.dart:76-84`

**Fix:** Move to `core/utils/helpers.dart` or a shared `IconMapper`.

---

### 13. DRY Violation: AppBar Pattern Duplicated [MEDIUM]

**Files:**
- `dashboard_page.dart:34-76` — inline SliverAppBar with avatar + notifications
- `payment_page.dart:39-81` — identical SliverAppBar pattern
- `core/widgets/main_app_bar.dart` — exists but is a plain AppBar (not SliverAppBar)

**Fix:** Create a reusable `SliverMainAppBar` widget in `core/widgets/`.

---

### 14. `SupportCategory.gradientColors` — Presentation Concern in Domain [MEDIUM]

**File:** `features/support/domain/entities/support_category.dart:8`

```dart
final List<int> gradientColors; // [0xFF0066CC, 0xFF003366]
```

Domain entities should not contain color data. Move to a presentation-layer mapping.

**Why:** Layer violation — domain shouldn't know about UI presentation.

---

### 15. `SupportTicket.status` Mismatch — Domain Docs vs Mock Data [MEDIUM]

**File:** `features/support/domain/entities/support_ticket.dart:6`
```dart
final String status; // 'in_progress' | 'resolved'
```
**File:** `features/support/data/repositories/mock_support_repository_impl.dart:52-53`
```dart
status: 'Dalam Proses',  // Not 'in_progress'
status: 'Selesai',        // Not 'resolved'
```

**Why:** Domain entity documents one convention, mock data uses display strings. This only works because status is displayed directly without mapping.

---

### 16. Dead `try/catch` Blocks in Mock Repositories [MEDIUM]

**Files:** `mock_payment_history_repository_impl.dart:11-21,67-69`, `mock_support_repository_impl.dart:11-44,49-69`

```dart
try {
  return const Success(Balance(...)); // ← const constructor can never throw
} catch (e) {
  return const Error(ServerFailure('Gagal memuat saldo'));
}
```

**Fix:** Remove the try/catch from mock data returns, or simulate actual error scenarios.

**Why:** Misleading code that gives a false sense of error handling.

---

### 17. `AppButton` Widget Exists but Is Unused [LOW]

**File:** `core/widgets/app_button.dart`

Every page creates buttons inline with `ElevatedButton.styleFrom()`. Either use `AppButton` everywhere or remove it.

---

### 18. No `analysis_options.yaml` Customization [LOW]

Uses `package:flutter_lints/flutter.yaml` with all rules commented out. Recommended additions:

```yaml
linter:
  rules:
    prefer_single_quotes: true
    require_trailing_commas: true
    always_declare_return_types: true
    avoid_unnecessary_containers: true
    sized_box_for_whitespace: true
    use_key_in_widget_constructors: true
```

---

### 19. Network Image URLs in Production Code [LOW]

**Files:**
- `dashboard_page.dart:58`, `payment_page.dart:63`, `main_app_bar.dart:52` — `https://i.pravatar.cc/150?img=5`
- `scanner_page.dart:53` — Unsplash URL

**Fix:** Should be local assets or come from user entity's `photoUrl`.

---

### 20. No Error/Retry UX [LOW]

Every page shows `Text(errorMessage)` on error with no retry button. Users are stuck on error states.

**Fix:** Adopt a reusable `ErrorRetryWidget` pattern.

---

### 21. `_BillSummaryCard` Uses `dynamic bill` Type [LOW]

**File:** `features/payment/presentation/pages/payment_page.dart:215`

```dart
final dynamic bill;
```

Should be `final Bill bill;`.

---

### 22. Missing `profile_injection.dart` [LOW]

Every feature except `auth` and `profile` has an injection module. `ProfileCubit` is constructed inline without DI.

---

### 23. `_monthName` Fallback in Helpers Is Locale-Specific [LOW]

**File:** `core/utils/helpers.dart:63-79`

Fallback month names are hardcoded in Indonesian (`'Mei'`, `'Agt'`, `'Okt'`). Minor inconsistency — `intl` handles localization properly but the fallback bypasses it.

---

## Summary Table

| # | Issue | Priority | Category |
|---|-------|----------|----------|
| 1 | No auth route guard (GoRouter redirect) | HIGH | Security |
| 2 | AuthCubit/ProfileCubit not in DI, no repositories | HIGH | Architecture |
| 3 | `copyWith` cannot null out fields (user, errorMessage) | HIGH | Bug |
| 4 | Unsafe type casting in SupportCubit/PaymentHistoryCubit | HIGH | Bug |
| 5 | Zero test coverage | HIGH | Quality |
| 6 | User/UserProfile entity duplication | MEDIUM | Architecture |
| 7 | Balance/Transaction store formatted strings | MEDIUM | Domain Modeling |
| 8 | Sequential awaits instead of Future.wait | MEDIUM | Performance |
| 9 | withOpacity() in build methods (GC pressure) | MEDIUM | Performance |
| 10 | 400+ line page files with private widgets | MEDIUM | Code Quality |
| 11 | Hardcoded strings outside AppStrings | MEDIUM | DRY / Maintainability |
| 12 | _getIcon() duplicated across features | MEDIUM | DRY |
| 13 | AppBar pattern duplicated (Sliver vs plain) | MEDIUM | DRY |
| 14 | gradientColors (UI) in domain entity | MEDIUM | Layer Violation |
| 15 | Status enum mismatch (domain docs vs mock data) | MEDIUM | Consistency |
| 16 | Dead try/catch blocks in mock repos | MEDIUM | Code Quality |
| 17 | AppButton widget unused | LOW | DRY |
| 18 | No lint customization | LOW | Code Quality |
| 19 | Hardcoded external image URLs | LOW | Robustness |
| 20 | No error/retry UX | LOW | UX |
| 21 | `dynamic bill` type instead of Bill | LOW | Type Safety |
| 22 | Missing profile_injection.dart | LOW | Consistency |
| 23 | Locale-specific fallback in helpers | LOW | i18n |

---

## Recommended Action Priority

1. **Fix first (HIGH):** Issues #3, #4 — actual bugs that can cause runtime crashes.
2. **Next (HIGH):** Issues #1, #2 — add auth guard, create auth/profile repositories, register in DI. This unblocks real backend integration.
3. **Then (HIGH):** Issue #5 — add cubit tests using `mocktail` + `bloc_test`. Start with `DashboardCubit` and `PaymentCubit`.
4. **After that (MEDIUM):** Issues #6, #7 — unify user entities, refactor domain types to raw values.
5. **Then (MEDIUM):** Issues #8, #9, #10, #11, #12, #13 — performance and DRY improvements.
6. **Then (MEDIUM):** Issues #14, #15, #16 — layer violations and consistency fixes.
7. **When time permits (LOW):** Issues #17-23 — use `AppButton`, tighten lints, fix types, add retry UX.
