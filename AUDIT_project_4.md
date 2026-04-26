# Water App — Forward-Looking Audit (AUDIT_project_4)

**Date:** 2026-04-26
**Scope:** Production-readiness, architectural gaps beyond prior audits, 2025-2026 Flutter best practices alignment
**Source:** Cross-referenced against Flutter official architecture guide (docs.flutter.dev), Very Good Ventures GoRouter best practices, DCM testing guide, and 2026 production architecture patterns
**Prior audits:** AUDIT_project.md (23 items), AUDIT_project_2.md (19 items) — this audit covers gaps those audits missed

---

## Revision Log

> **[EDIT 2026-04-26]:** Audit ini telah diperbaiki berdasarkan verifikasi langsung ke codebase (`flutter analyze`, `grep`, dan pembacaan source file). Perubahan utama:
> 1. **`C-01`**: Framing "CRITICAL blocker" diubah untuk mencerminkan konteks proyek **mock-only portfolio app** (bukan production app dengan backend).
> 2. **`L-04`**: Koreksi faktual — `AppTextStyles` sebagian besar menggunakan `static final` (cached), bukan getter. Klaim asli audit terlalu general.
> 3. **`H-07` (NEW)**: Ditambahkan item baru untuk 2 compile errors aktual di `balance_card.dart` yang terlewatkan pada audit asli.

---

## Executive Summary

The codebase has strong architectural discipline. The prior two audits fixed ~22 of 29 items covering security, DI, type safety, testing, and DRY. This audit identifies **21 items** in areas the prior audits didn't cover: production observability, environment configuration, ThemeExtension design system, service layer architecture, navigation enhancements, testing depth, and active compile errors.

---

## CRITICAL — Blockers for Production Deployment

### C-01: No Environment Configuration

**Files affected:** All `lib/` + project root

- No `.env` file or equivalent
- No `flutter_dotenv` or `envied` in `pubspec.yaml`
- No `--dart-define` usage
- No build flavors (dev/staging/production)

All future configuration points (API base URL, client ID, feature flags) will be hardcoded or stored insecurely.

**Fix:**
```yaml
# pubspec.yaml — add:
dependencies:
  envied: ^0.5.0

dev_dependencies:
  envied_generator: ^0.5.0
  build_runner: ^2.4.0
```

```dart
// lib/core/env/app_env.dart
import 'package:envied/envied.dart';

part 'app_env.g.dart';

@Envied(path: '.env')
abstract class AppEnv {
  @EnviedField(obfuscate: true)
  static const String apiBaseUrl = _AppEnv.apiBaseUrl;

  @EnviedField(defaultValue: 'development')
  static const String environment = _AppEnv.environment;
}
```

**Why:** Without this, production builds will need code changes to point to real APIs. Obfuscated env vars prevent secrets in source control.

---

### C-02: No Observability Stack

**Files affected:** Project root, `pubspec.yaml`

Zero production monitoring:
- No crash reporting (`firebase_crashlytics` or `sentry_flutter`)
- No analytics (`firebase_analytics`)
- No structured logging (`logging` package is transitive only, unused)
- No performance monitoring

**Fix:**
```yaml
dependencies:
  firebase_core: ^3.0.0
  firebase_crashlytics: ^4.0.0
  firebase_analytics: ^11.0.0
  logging: ^1.2.0
```

```dart
// lib/core/logger/app_logger.dart
import 'package:logging/logging.dart';

class AppLogger {
  static final Logger _logger = Logger('water_app');

  static void init() {
    Logger.root.level = kDebugMode ? Level.ALL : Level.WARNING;
    Logger.root.onRecord.listen((record) {
      final message = '${record.level.name}: ${record.time}: ${record.message}';
      if (record.level >= Level.SEVERE) {
        FirebaseCrashlytics.instance.recordFlutterFatalError(
          FlutterErrorDetails(exception: Exception(message)),
        );
      }
      debugPrint(message);
    });
  }

  static void info(String message) => _logger.info(message);
  static void warning(String message) => _logger.warning(message);
  static void error(String message, [Object? error, StackTrace? stack]) =>
      _logger.severe(message, error, stack);
}
```

**Why:** Silent failures in production are invisible. Crashlytics catches unhandled exceptions. Structured logging enables debugging production issues.

---

## HIGH — Architecture & Design Gaps

### H-01: Minimal Failure Type Hierarchy

**File:** `lib/core/errors/failures.dart`

Only 2 failure types: `ServerFailure` and `CacheFailure`. A water utility app needs at minimum:

```dart
sealed class Failure extends Equatable {
  const Failure(this.message);
  final String message;
}

class ServerFailure extends Failure { const ServerFailure(super.message); }
class CacheFailure extends Failure { const CacheFailure(super.message); }
class NetworkFailure extends Failure { const NetworkFailure(super.message); }
class AuthFailure extends Failure { const AuthFailure(super.message); }
class ValidationFailure extends Failure { const ValidationFailure(super.message); }
class PermissionFailure extends Failure { const PermissionFailure(super.message); }
class PaymentFailure extends Failure { const PaymentFailure(super.message); }
class NotFoundFailure extends Failure { const NotFoundFailure(super.message); }
```

**Also missing:** A failure-to-user-message mapping. Currently each mock repo sets `message` ad-hoc. Create:
```dart
// lib/core/errors/error_messages.dart
extension FailureMessage on Failure {
  String get userMessage => switch (this) {
    NetworkFailure() => AppStrings.errorNetwork,
    AuthFailure() => AppStrings.errorAuth,
    PaymentFailure() => AppStrings.errorPayment,
    _ => AppStrings.errorGeneric,
  };
}
```

**Why:** Sealed class pattern matching on failure types produces exhaustive, type-safe error handling. User-facing messages should be centralized, not scattered.

---

### H-02: No `ThemeExtension` for Design System

**Files affected:** `lib/core/theme/`, all widgets

The app references `AppColors.primary` and `AppSizes.padding` as static class members in 150+ locations. This is the pre-`ThemeExtension` pattern and prevents:

- Brand/theme swapping at runtime
- Accessibility text scaling with proportional spacing
- Unit testing widgets with custom theme values via `MaterialApp(theme: ...)`

**Fix:**
```dart
// lib/core/theme/app_colors_extension.dart
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final Color primary;
  final Color primaryContainer;
  final Color surface;
  // ... all 20+ app colors

  const AppColorsExtension({required this.primary, ...});

  @override
  AppColorsExtension copyWith({Color? primary, ...}) => ...;

  @override
  AppColorsExtension lerp(covariant AppColorsExtension? other, double t) => ...;
}
```

```dart
// lib/core/theme/app_sizes_extension.dart
class AppSizesExtension extends ThemeExtension<AppSizesExtension> {
  final double padding;
  final double radiusSmall;
  final double radiusMedium;
  // ...

  /// Scales all sizes proportionally for accessibility
  factory AppSizesExtension.standard() => const AppSizesExtension(padding: 20, ...);
  factory AppSizesExtension.accessible() => const AppSizesExtension(padding: 28, ...);
}
```

```dart
// Usage — replace 150+ static references:
// Before: AppColors.primary
// After:  Theme.of(context).extension<AppColorsExtension>()!.primary

// Before: AppSizes.padding
// After:  Theme.of(context).extension<AppSizesExtension>()!.padding
```

**Why:** ThemeExtensions are the official Flutter 2026 pattern for custom design tokens. They enable test-time injection and runtime theme swapping.

---

### H-03: `withOpacity()` Deprecation — ~70 Instances

**Files affected:** `app_router.dart`, `app_theme.dart`, `category_grid.dart`, `dashboard_page.dart`, `payment_page.dart`, `balance_card.dart`, `scanner_page.dart`, and ~7 other files

Flutter 3.27+ deprecates `withOpacity()` in favor of `withValues(alpha:)`. The codebase has **~70** `withOpacity()` calls and **zero** `withValues()` calls.

The project's SDK constraint is `^3.5.3`, below the threshold. When upgrading:
- Every `Color.withOpacity(0.95)` must become `Color.withValues(alpha: 0.95)`
- Behavior is identical — pure find-and-replace
- Blocked by SDK upgrade (requires Flutter 3.27 / Dart 3.6+)

> **[EDIT 2026-04-26]:** Jumlah instance diperbarui dari 68 menjadi ~70 berdasarkan hasil `grep` terbaru.

**Fix:** After upgrading SDK, run:
```bash
# Find all instances
grep -rn "\.withOpacity(" lib/

# Replace pattern — manual verification recommended
# .withOpacity(X) → .withValues(alpha: X)
```

**Why:** Major Flutter releases eventually remove deprecated APIs. Proactive migration avoids breakage.

---

### H-04: Dark Theme Incomplete — Missing 4 Component Themes

**File:** `lib/core/theme/app_theme.dart`

Dark theme (lines 114-174) omits these theme configurations present in light:
| Component | Light Theme | Dark Theme |
|---|---|---|
| `elevatedButtonTheme` | Lines 44-54 | **Missing** |
| `outlinedButtonTheme` | Lines 56-65 | **Missing** |
| `inputDecorationTheme` | Lines 92-106 | **Missing** |
| `dividerTheme` | Lines 108-110 | **Missing** |

**Fix:** Port all 4 theme component configurations from light theme into dark theme with appropriate dark-mode colors.

**Why:** Incomplete dark mode causes layout inconsistencies when users switch to system dark mode.

---

### H-05: No Widget Tests, Integration Tests, or Golden Tests

**Current test coverage:** 7 cubit unit tests only (6 feature cubits + core utils). Scanner cubit test is notably absent.

| Test Layer | Present | Missing |
|---|---|---|
| Unit (cubit) | 6 feature cubits + core utils | scanner_cubit |
| Widget | **None** | All pages, all widgets |
| Golden | **None** | Visual regression for all pages |
| Integration | **None** | Login → Dashboard → Payment → Success flow |
| Repository | **None** | Mock repo return value tests |

**Fix priority:**

**Phase 1 — Widget tests for critical pages:**
```dart
// test/features/dashboard/presentation/pages/dashboard_page_test.dart
testWidgets('shows loading indicator then usage chart on success', (tester) async {
  when(() => mockRepo.getMonthlyUsage())
      .thenAnswer((_) async => Success(usageData));

  await tester.pumpWidget(
    MaterialApp(home: BlocProvider.value(value: cubit, child: DashboardPage())),
  );
  await tester.pump();

  expect(find.byType(UsageChart), findsOneWidget);
  expect(find.byType(LoadingIndicator), findsNothing);
});
```

**Phase 2 — Golden tests:**
```yaml
dev_dependencies:
  alchemist: ^0.9.0  # golden test toolkit for Flutter
```

**Phase 3 — Integration tests:**
```dart
// integration_test/app_flow_test.dart
testWidgets('full payment flow', (tester) async {
  await tester.pumpWidget(WaterApp());
  // Enter phone → tap login → verify dashboard → tap payment → verify QRIS
});
```

**Why:** Cubit tests verify logic. Widget tests verify rendering. Integration tests verify end-to-end flows. The current test pyramid has no middle or top.

---

### H-06: GoRouter Missing Production Patterns

**File:** `lib/routing/app_router.dart`

The router has the basics (redirect, StatefulShellRoute) but misses these production patterns:

| Pattern | Current | Recommended |
|---|---|---|
| **type-safe routes** | `'/dashboard'` strings | `@TypedGoRoute()` with `go_router_builder` |
| **errorBuilder** | **Missing** | Graceful 404 page with navigation back |
| **refreshListenable** | **Missing** | Auth state change auto-re-evaluates redirect |
| **CustomTransitionPage** | Default transitions | Slide/fade transitions by context |
| **parentNavigatorKey** for overlays | **Missing** | Full-screen modals break out of shell |
| **NavigatorKey debugLabels** | None | Unique labels for debugging |

**Fix:**
```dart
// lib/routing/app_router.dart
static final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
static final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

static final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  refreshListenable: sl<AuthCubit>(),  // re-evaluate redirect on auth change
  initialLocation: AppRoutes.login,
  redirect: (context, state) { /* existing logic */ },
  errorBuilder: (context, state) => NotFoundScreen(error: state.error),
  routes: [
    StatefulShellRoute.indexedStack(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, navigationShell) => MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(
            path: AppRoutes.dashboard,
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const DashboardPage(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) =>
                  FadeTransition(opacity: animation, child: child),
            ),
          ),
        ]),
        // ... other branches
      ],
    ),
    // Full-screen routes outside shell:
    GoRoute(
      path: AppRoutes.payment,
      parentNavigatorKey: _rootNavigatorKey,  // breaks out of shell
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const PaymentPage(),
        transitionsBuilder: (_, animation, __, child) =>
            SlideTransition(position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(animation)),
      ),
    ),
  ],
);
```

**Why:** Type-safe routes eliminate string-based navigation bugs. `refreshListenable` ensures auth redirect re-triggers on logout. Custom transitions improve UX. `errorBuilder` prevents blank screens on invalid routes.

---

### H-07: Active Compile Errors in `balance_card.dart` *(NEW — Ditemukan pada Verifikasi)*

**File:** `lib/features/payment_history/presentation/widgets/balance_card.dart:95`

Dua error ini lolos dari audit sebelumnya namun terdeteksi oleh `flutter analyze`:

```
error • Invalid constant value • balance_card.dart:95:20
error • The getter 'primaryFixed50' isn't defined for the type 'AppColors' • balance_card.dart:95:30
```

**Root cause:**
```dart
const Positioned(
  top: -40,
  right: -40,
  child: DecorativeBlob(
    color: AppColors.primaryFixed50,  // ❌ Tidak terdefinisi di AppColors
    size: 128,
  ),
),
```

`AppColors` tidak memiliki getter `primaryFixed50`. Penggunaan di dalam `const` constructor juga invalid karena referensi ke getter yang tidak ada tidak dapat di-evaluasi sebagai constant value.

**Fix:**
```dart
// 1. Tambahkan ke AppColors (lib/core/constants/app_colors.dart):
static const Color primaryFixed50 = Color(0x80d5e3ff);  // 50% alpha dari primaryFixed

// 2. Atau ganti referensi di balance_card.dart dengan existing color:
color: AppColors.primaryFixed.withOpacity(0.5),  // Hati-hati: tidak bisa di const context
// Solusi: bukan const constructor:
Positioned(
  ...
  child: DecorativeBlob(
    color: AppColors.primaryFixed.withOpacity(0.5),
    size: 128,
  ),
)
```

**Why:** Ini adalah error kompilasi aktual yang memblokir build bersih. Harus diperbaiki sebelum build release.

> **[EDIT 2026-04-26]:** Item `H-07` ini ditambahkan karena merupakan temuan aktual dari `flutter analyze` yang tidak tercakup dalam audit asli.

---

## MEDIUM — Code Quality & Maintainability

### M-01: `Future.delayed` in Presentation Layer

**Files:**
- `lib/features/scanner/presentation/bloc/scanner_cubit.dart:14` — 300ms delay in cubit
- `lib/features/scanner/presentation/pages/scanner_page.dart:39` — 200ms UI animation delay
- `lib/features/payment/presentation/widgets/payment_success_overlay.dart:61` — 3000ms auto-dismiss

Mock delays belong in repositories, not cubits or widgets. `scanner_cubit.dart:14`'s `Future.delayed(const Duration(milliseconds: 300))` between `capturing` and `processing` states should be in `MockScannerRepository.submitScan()`.

**Fix:** Move `scanner_cubit.dart:14` delay to `mock_scanner_repository_impl.dart`. Keep genuine UI animation delays where they are but add comments explaining they are UX delays, not mock behavior.

**Why:** When switching to real repositories, cubit-level delays won't be removed because they look like business logic.

---

### M-02: Unused Dependencies in pubspec.yaml

**Files affected:** `pubspec.yaml`

These packages are declared but have **zero references** in `lib/`:
| Package | pubspec Line | Status |
|---|---|---|
| `google_maps_flutter` | 41 | Unused — 0 references |
| `lottie` | 45 | Unused — 0 references |
| `hive` / `hive_flutter` | 42-43 | Unused — 0 references |
| `shared_preferences` | 47 | Unused — 0 references |

**Fix:** Remove unused deps now. Re-add when features using them are implemented. Or keep `hive` + `shared_preferences` and build the local data source layer (see H-08 rekomendasi extended di bawah).

**Why:** Unused dependencies bloat app size, slow CI, and add maintenance burden.

---

### M-03: No Widget Keys for Testability

**Files affected:** `transaction_list.dart`, `ticket_list.dart`, `category_grid.dart`, `login_page.dart`, `filter_chips.dart`

Zero `ValueKey` or `ObjectKey` on interactive or repeatable widgets. Testers cannot use `find.byKey()` for any specific widget.

**Fix:**
```dart
// transaction_list.dart — list items
ListView.separated(
  itemBuilder: (context, index) => TransactionTile(
    key: ValueKey(transaction.id),  // ADD THIS
    transaction: transaction,
  ),
)

// login_page.dart — login buttons
ElevatedButton.icon(
  key: const ValueKey('phoneLoginButton'),  // ADD THIS
  onPressed: ...,
  icon: ...,
  label: ...,
)
```

**Why:** Widget tests that `find.byType(ElevatedButton)` match all 3 login buttons. `find.byKey(ValueKey('phoneLoginButton'))` matches exactly one.

---

### M-04: Inconsistent Mock Delays Across Features

**Files:** All 7 `mock_*_repository_impl.dart` files

Mock delays range from 200ms to 2000ms with no pattern. Same operation types differ across features:

| Operation | Fastest | Slowest |
|---|---|---|
| Data fetch | 300ms (payment_history) | 800ms (dashboard, auth) |
| Write/submit | 200ms (auth.logout) | 2000ms (payment.payBill) |

**Fix:**
```dart
// lib/core/constants/mock_config.dart
class MockConfig {
  static const Duration readDelay = Duration(milliseconds: 500);
  static const Duration writeDelay = Duration(milliseconds: 1000);
  static const Duration authDelay = Duration(milliseconds: 800);
}
```

**Why:** Centralized delays make behavior predictable during development and enable switching to `Duration.zero` for fast integration test runs.

---

### M-05: No i18n Pipeline — Hardcoded Indonesian Locale

**Files affected:** `lib/core/utils/helpers.dart` (6 instances), all `AppStrings`

`'id_ID'` locale is hardcoded in 6 places in `helpers.dart`. App strings are Indonesian-only. No `flutter_localizations` or `intl` ARB workflow.

Even for a single-locale app, this blocks:
- Future localization to English/regional languages
- Accessibility screen reader language detection
- Number/date formatting in user's device locale

**Fix — Phase 1 (minimal):**
```dart
// lib/core/utils/helpers.dart — extract locale constant:
static const String _defaultLocale = 'id_ID';

static String formatCurrency(double amount) {
  return NumberFormat.currency(locale: _defaultLocale, symbol: 'Rp ', decimalDigits: 0)
      .format(amount);
}
```

**Fix — Phase 2 (production):** Add `flutter_localizations` and `intl` ARB files:
```yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: ^0.19.0
```

**Why:** Even single-locale apps benefit from `intl` for proper number/date formatting. Extraction to ARB enables easy future localization.

---

### M-06: Missing `sort_child_properties_last` and `require_trailing_commas` Coverage

**File:** `analysis_options.yaml`

These two rules are enabled but inconsistently applied across the codebase — particularly in widget constructors with many named parameters.

**Fix:** Run `dart fix --apply` and ensure CI blocks PRs that violate these rules.

**Why:** Consistent parameter ordering improves readability. Trailing commas produce cleaner diffs.

---

## LOW — Polish & Future-Readiness

### L-01: No Accessibility Annotations

**Files affected:** All widget files

Zero `Semantics` widgets. Zero `semanticsLabel` on icons or images. No `MergeSemantics`/`ExcludeSemantics` for logical groups. Screen readers (TalkBack, VoiceOver) will read raw widget labels which may be incomplete or misleading.

**Fix:**
```dart
// login_page.dart — add semantics labels
IconButton(
  icon: const Icon(Icons.person),
  semanticLabel: AppStrings.profileIcon,  // ADD
  onPressed: ...,
)

ElevatedButton.icon(
  key: const ValueKey('phoneLoginButton'),
  onPressed: ...,
  label: const Semantics(
    label: AppStrings.continueWithPhone,
    child: Text(AppStrings.continueWithPhone),
  ),
)
```

**Why:** Flutter's accessibility tree is auto-generated but incomplete without explicit Semantics. WCAG compliance requires labeled interactive elements.

---

### L-02: No `ThemeMode` Toggle in Settings

**Files affected:** `lib/features/profile/presentation/pages/profile_page.dart` (settings card), `lib/app.dart`

Users cannot override system dark mode. The app follows `ThemeMode.system` with no user-facing toggle.

**Fix:** Add a `ThemeModeCubit` or store preference in `SharedPreferences`:
```dart
enum ThemePreference { system, light, dark }
// Read from SharedPreferences on startup, write on change
// Wire to MaterialApp's themeMode
```

**Why:** Common UX expectation. Many users prefer dark mode even during daytime.

---

### L-03: Missing Type-Safe Route Definitions

**File:** `lib/routing/app_router.dart`, `lib/routing/app_routes.dart`

Routes use raw strings: `'/dashboard'`, `'/payment'`. Rename a route and the compiler won't catch callers.

**Fix:**
```yaml
dev_dependencies:
  go_router_builder: ^2.7.0
  build_runner: ^2.4.0
```

```dart
// lib/routing/app_router.dart
part 'app_router.g.dart';

@TypedGoRoute<DashboardRoute>(path: '/dashboard')
class DashboardRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) => const DashboardPage();
}

// Usage:
// context.push(DashboardRoute().location)  // type-safe, compiler-verified
```

**Why:** Type-safe routes eliminate the entire class of "route not found" runtime errors.

---

### L-04: `AppTextStyles` — Partially Cached, but `textTheme` Getter Recreates Object

**File:** `lib/core/constants/app_text_styles.dart`

> **[EDIT 2026-04-26]:** Klaim asli audit menyatakan *"Each `static TextStyle get headingLarge => ...` creates a new `TextStyle` on every access"*. **Ini tidak akurat.** Setelah verifikasi langsung, mayoritas styles (`h1`, `h2`, `h3`, `bodyLg`, `bodyMd`, `bodySm`, `labelCaps`, `button`) dideklarasikan sebagai **`static final`**, yang berarti **sudah di-cache** di class level dan tidak recreate setiap access.
>
> Namun, masih ada masalah nyata:
> 1. **`textTheme` getter (baris 68-78)** recreate `TextTheme` object setiap kali dipanggil.
> 2. **`GoogleFonts` calls tidak bisa `const`** karena bergantung pada runtime font loading.

**Fix:** Cache `textTheme` sebagai `static final` juga:
```dart
// Before (recreates every call):
static TextTheme get textTheme => TextTheme(
  headlineLarge: h1,
  headlineMedium: h2,
  ...
);

// After (cached):
static final TextTheme textTheme = TextTheme(
  headlineLarge: h1,
  headlineMedium: h2,
  ...
);
```

**Why:** `static final` computes once and caches. `const` is zero-cost at runtime. Getter creates new objects every access.

---

### L-05: No Deep Linking Infrastructure

**Files affected:** Project root, `pubspec.yaml`

GoRouter supports deep links but the app has no `app_links` or `uni_links` package. QR scan results, payment confirmations, or bill details can't be deep-linked from notifications.

**Fix:**
```yaml
dependencies:
  app_links: ^6.0.0
```

```dart
// lib/app.dart
final appLinks = AppLinks();
appLinks.uriLinkStream.listen((uri) {
  // Navigate to relevant route
});
```

**Why:** Even at mock stage, designing the deep link architecture early avoids retrofitting later.

---

## EXTENDED — Data Layer Abstraction (Moved from C-01)

> **[EDIT 2026-04-26]:** Item asli `C-01` berjudul *"Complete Absence of Service/API Layer Architecture"* dan dikategorikan CRITICAL. Setelah verifikasi konteks proyek sebagai **mock-only portfolio app** (AGENTS.md: "MOCK ONLY — tidak ada backend/API real"), framing "CRITICAL blocker for production deployment" dinilai tidak sesuai konteks. Item ini dipindahkan ke bagian **Extended / Future-Readiness** sebagai arsitektur yang perlu dipersiapkan *jika* ada rencana integrasi backend di masa depan.

### EXT-01: Missing Data Source Abstraction Layer

**Files affected:** All 7 feature `data/repositories/`

Every mock repository returns `Success(...)` directly from hardcoded data. There is **zero** intermediate layer between repository contracts and data sources:

```
Current:  Repository → hardcoded data
Needed:   Repository → ApiDataSource + LocalDataSource → HTTP/Database
```

**What's missing (for future backend integration):**
- HTTP client wrapper (`Dio` atau `http.Client`)
- API configuration (base URL, headers, auth tokens)
- Request interceptor pipeline (logging, retry, auth token injection)
- Response serialization layer (JSON → domain entity mapping)
- Cache-first data strategy
- Offline support pattern

**Fix (when backend is planned):**
```
lib/core/network/
  api_client.dart          — wraps Dio/http with base config, interceptors
  api_response.dart        — typed API response wrapper
  network_info.dart        — connectivity check wrapper

lib/features/{feature}/data/
  datasources/
    {feature}_remote_data_source.dart    — raw API calls
    {feature}_local_data_source.dart     — local cache (Hive/SQLite)
  repositories/
    {feature}_repository_impl.dart       — composes remote + local, implements domain contract
```

**Why:** Saat ini arsitektur mock memang cukup untuk portfolio. Namun jika ada rencana menghubungkan backend, seluruh data source pattern harus dibangun dari nol. Persiapan awal (scaffolding `core/network/`) mengurangi technical debt di masa depan.

---

## Summary Table

| ID | Issue | Priority | Category |
|----|-------|----------|----------|
| C-01 | No environment configuration | CRITICAL | Config |
| C-02 | No observability (logging, crashlytics, analytics) | CRITICAL | Production |
| H-01 | Minimal failure type hierarchy (2 types) | HIGH | Error Handling |
| H-02 | No ThemeExtension for design system | HIGH | Design System |
| H-03 | ~70 withOpacity() calls → withValues(alpha:) migration | HIGH | Deprecation |
| H-04 | Dark theme missing 4 component themes | HIGH | Theme |
| H-05 | No widget/integration/golden tests | HIGH | Testing |
| H-06 | GoRouter missing errorBuilder, refreshListenable, type-safe routes | HIGH | Navigation |
| **H-07** | **Active compile errors in balance_card.dart** | **HIGH** | **Build Blocker** |
| M-01 | Future.delayed in cubit layer | MEDIUM | Clean Code |
| M-02 | 4 unused dependencies in pubspec | MEDIUM | Maintenance |
| M-03 | No ValueKeys on interactive widgets | MEDIUM | Testability |
| M-04 | Inconsistent mock delays across features | MEDIUM | Consistency |
| M-05 | Hardcoded Indonesian locale, no i18n pipeline | MEDIUM | i18n |
| M-06 | Incomplete lint rule coverage | MEDIUM | Code Quality |
| L-01 | Zero accessibility annotations (Semantics) | LOW | Accessibility |
| L-02 | No ThemeMode toggle in UI settings | LOW | UX |
| L-03 | String-based GoRouter paths (no typed routes) | LOW | Type Safety |
| L-04 | AppTextStyles textTheme getter recreates object | LOW | Performance |
| L-05 | No deep linking infrastructure | LOW | Feature Readiness |
| EXT-01 | No data source abstraction layer | EXTENDED | Future Architecture |

---

## Priority Order (Recommended Sequence)

### Milestone 1 — Build Stability (Immediate)
1. **H-07** Fix compile errors di `balance_card.dart` (menghalangi `flutter build` bersih)

### Milestone 2 — Production Foundation (before backend connection)
2. **C-01** Environment configuration (`envied`)
3. **C-02** Observability stack (Crashlytics, analytics, logging)

### Milestone 3 — Architecture Hardening
4. **H-01** Expand failure types (6+ sealed subtypes)
5. **H-02** ThemeExtension for AppColors + AppSizes
6. **H-06** GoRouter production patterns (typed routes, errorBuilder, refreshListenable)

### Milestone 4 — Testing & Quality
7. **H-05** Widget tests for critical pages (dashboard, payment, login)
8. **H-05** Integration test: login → dashboard → payment → success flow
9. **M-03** ValueKeys on interactive widgets
10. **M-04** Centralized mock delay config

### Milestone 5 — Polish & Debt
11. **H-03** withOpacity → withValues (when upgrading SDK)
12. **H-04** Complete dark theme
13. **M-01** Move cubit delays to repositories
14. **M-02** Remove unused dependencies (atau implementasikan fitur terkait)
15. **M-05** Extract locale constant from helpers.dart
16. **M-06** Enforce lint rules in CI
17. **L-01** through **L-05** — accessibility, theme toggle, type-safe routes, style caching, deep links

### Milestone 6 — Future Backend Integration (Extended)
18. **EXT-01** Scaffolding data source layer (`core/network/`, remote/local datasources)

---

## References

- [Flutter Official Architecture Guide (2026)](https://docs.flutter.dev/app-architecture/guide) — ViewModel pattern, repository pattern, use-case guidelines
- [Very Good Ventures — GoRouter Best Practices (2026)](https://verygood.ventures/blog/routing-best-practices-in-flutter/) — type-safe routes, auth guards, shell navigation
- [Flutter 2026 Production Architecture (Softaims)](https://softaims.com/blog/flutter-production-architecture-clean-code-2026) — folder structure, Riverpod vs get_it, freezed, sealed Failure
- [DCM — Testing Flutter Hard Parts (2025)](https://dcm.dev/blog/2025/07/30/navigating-hard-parts-testing-flutter-developers/) — context-free testing, mock patterns, golden tests
- [Flutter Offline-First Design Pattern](https://docs.flutter.dev/app-architecture/design-patterns/offline-first) — local-first reads, optimistic writes, sync strategy
- [Flutter Accessibility Guide](https://docs.flutter.dev/ui/accessibility) — Semantics, screen readers, WCAG

(End of file)
