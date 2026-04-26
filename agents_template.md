# AGENTS.md — <Project Name>

> Dokumen ini berisi konteks penting untuk AI agent yang bekerja pada project ini.
> Baca file ini sebelum mulai coding untuk memahami arsitektur dan konvensi project.

---

## 1. Project Overview

| Item | Value |
|------|-------|
| **Nama** | <Project Name> |
| **Tipe** | <Flutter App / Web / Desktop> |
| **Fokus** | <Deskripsi singkat fokus project> |
| **Data** | <MOCK ONLY / Backend API / Hybrid> |
| **Target Platform** | <Mobile / Web / Desktop / Multi-platform> |

### Fitur Utama
1. **<Fitur 1>** — <Deskripsi singkat>
2. **<Fitur 2>** — <Deskripsi singkat>
3. **<Fitur 3>** — <Deskripsi singkat>

---

## 2. Architecture & Stack

### Pattern
- **Clean Architecture + Feature-First**
- Setiap feature punya folder sendiri: `data/`, `domain/`, `presentation/`

### State Management
- **`flutter_bloc` (Cubit)** — dipakai di semua feature.
- Bloc/Cubit file ada di `features/<name>/presentation/bloc/`
- **Naming Convention**:
  - Cubit: `<Feature>Cubit` (e.g., `DashboardCubit`)
  - State: `<Feature>State` (e.g., `DashboardState`)
  - Event (jika pakai Bloc): `<Feature><Action>` (e.g., `DashboardLoadRequested`)
- **Cubit Pattern**:
  - Constructor: `super(InitialState())`
  - Method: `Future<void> <action>() async { emit(Loading()); final result = await repo.action(); result.fold(...) }`
  - State class: `sealed class <Feature>State` dengan `initial`, `loading`, `loaded`, `error`

### Dependency Injection
- **`get_it`** (service locator pattern)
- Register di `lib/features/<feature>/<feature>_injection.dart`
- Global setup di `lib/injection_container.dart`
- **Urutan Init**: Core → Features (per feature injection) → Routing
- **Pattern**:
  ```dart
  sl.registerLazySingleton<<Interface>>(() => <Impl>());
  sl.registerFactory(() => <Cubit>(sl()));
  ```

### Routing
- **`go_router`** (declarative routing)
- Definisi route di `lib/routing/app_routes.dart`
- Router config di `lib/routing/app_router.dart`
- **Naming Convention**:
  - Route name: `/<feature>` (e.g., `/dashboard`, `/payment`)
  - Route constant: `static const <feature> = '/<feature>'` di `AppRoutes`
- **Navigasi**: `context.go(AppRoutes.<feature>)` atau `context.push(AppRoutes.<feature>)`

### Result Pattern
- Pakai sealed class `Result<T>` (`Success`, `Error`) di `lib/core/utils/result.dart`
- Repository selalu return `Future<Result<T>>`
- **Usage**:
  ```dart
  final result = await repository.action();
  result.fold(
    (failure) => emit(Error(failure.message)),
    (data) => emit(Loaded(data)),
  );
  ```

---

## 3. Directory Structure

```
lib/
├── main.dart
├── app.dart                    # MaterialApp.router dengan theme
├── injection_container.dart    # Global DI setup (get_it)
├── core/                       # Shared resources (jangan import dari features!)
│   ├── constants/              # AppColors, AppTextStyles, AppAssets, AppStrings
│   ├── theme/                  # AppTheme (light & dark mode)
│   ├── utils/                  # Extensions, Helpers, Result<T>
│   ├── widgets/                # Reusable widgets (AppButton, AppBottomSheet, LoadingIndicator)
│   └── errors/                 # Failure classes
├── routing/
│   ├── app_router.dart
│   └── app_routes.dart
└── features/                   # Feature-first modules
    ├── <feature1>/
    ├── <feature2>/
    └── <feature3>/
        ├── data/
        │   ├── models/         # Data models (extends entity)
        │   └── repositories/   # <Mock / API> implementations
        ├── domain/
        │   ├── entities/       # Pure business entities
        │   └── repositories/   # Abstract contracts
        ├── presentation/
        │   ├── bloc/           # Cubit + State
        │   ├── pages/          # Screens (StatelessWidget + BlocProvider)
        │   └── widgets/        # Feature-specific widgets
        └── <feature>_injection.dart

assets/
├── images/
├── icons/
└── animations/                 # Lottie JSON files
```

### Aturan Import
- **`core/` boleh di-import dari mana saja.**
- **Feature tidak boleh import feature lain!** Kalau butuh shared logic, pindahkan ke `core/`.
- Routing (`go_router`) handle navigasi antar page.
- **Circular Dependency Prevention**: Feature → Core (OK), Feature → Feature (NO), Core → Feature (NO)

---

## 4. Key Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.6      # State management
  go_router: ^14.3.0        # Navigation
  get_it: ^7.7.0            # DI
  equatable: ^2.0.5         # Value equality
  intl: ^0.19.0             # Date/currency formatting
  # <Tambahkan package lain sesuai kebutuhan>

dev_dependencies:
  bloc_test: ^9.1.7         # Cubit/Bloc testing
  mocktail: ^1.0.4          # Mocking untuk test
  flutter_test:
    sdk: flutter
```

---

## 5. Design System

### Colors (`lib/core/constants/app_colors.dart`)
- `primary`: `<#HEX>`
- `secondary`: `<#HEX>`
- `accent`: `<#HEX>`
- Light/Dark theme setup di `AppTheme`.

### Typography
- Font: <Inter / Poppins / System default>
- Styles: `headlineLarge`, `headlineMedium`, `titleLarge`, `bodyLarge`, `bodyMedium`, `labelLarge`, `button`.

### Reusable Widgets
- **`AppButton`** — Elevated button dengan loading state, icon, outlined variant.
- **`AppBottomSheet`** — Bottom sheet dengan drag handle & safe area.
- **`LoadingIndicator`** — Centered `CircularProgressIndicator`.

### Spacing
- Gunakan konstanta spacing: `4`, `8`, `12`, `16`, `24`, `32`, `48`
- Hindari hardcoded magic numbers untuk padding/margin

---

## 6. Assets & Missing Files

### ⚠️ WAJIB Manual Setup
File berikut **harus didownload/disiapkan manual**:

| File | Tipe | Catatan |
|------|------|---------|
| `assets/animations/<name>.json` | Lottie | Download dari [LottieFiles](https://lottiefiles.com/) |
| `assets/images/placeholder.png` | PNG | Placeholder image |
| `assets/icons/app_logo.png` | PNG | App logo |

### Sudah terdaftar di `pubspec.yaml`
```yaml
assets:
  - assets/images/
  - assets/icons/
  - assets/animations/
```

---

## 7. Feature Details

### <Feature 1> (`features/<feature1>/`)
- **Entity**: `<EntityName>` (field1, field2, field3)
- **Repo**: `<RepositoryImpl>` — <Deskripsi implementasi>
- **Cubit**: `<Feature>Cubit` — <Deskripsi method>
- **Widgets**: <List widget utama>

### <Feature 2> (`features/<feature2>/`)
- **Entity**: `<EntityName>` (field1, field2, field3)
- **Repo**: `<RepositoryImpl>` — <Deskripsi implementasi>
- **Cubit**: `<Feature>Cubit` — <Deskripsi method>
- **Widgets**: <List widget utama>

### <Feature 3> (`features/<feature3>/`)
- **Entity**: `<EntityName>` (field1, field2, field3)
- **Repo**: `<RepositoryImpl>` — <Deskripsi implementasi>
- **Cubit**: `<Feature>Cubit` — <Deskripsi method>
- **Widgets**: <List widget utama>

---

## 8. Mock Data Strategy

### Prinsip
- Semua repository adalah **mock** — tidak ada network call (jika frontend only)
- Gunakan `Future.delayed()` untuk simulasi latency (300ms - 1s)
- Data dummy harus **realistis** dan **relevan** dengan konteks target user

### Format Data Dummy
- **Nama**: Gunakan nama yang sesuai konteks lokal
- **Mata Uang**: <IDR / USD / dll> dengan format `intl`
- **Tanggal**: Format lokal — `dd MMM yyyy` atau `dd/MM/yyyy`
- **Alamat**: Gunakan format alamat lokal
- **Email**: Gunakan format email yang sesuai konteks

### Contoh Mock Data
```dart
final mockEntity = <Entity>(
  id: 'ID-001',
  name: '<Nama Lokal>',
  // field lainnya
);
```

---

## 9. Haptic Feedback

### Kapan Dipakai
- **Tombol Confirm/Submit**: `HapticFeedback.mediumImpact()`
- **Success State**: `HapticFeedback.lightImpact()`
- **Error State**: `HapticFeedback.heavyImpact()`
- **Navigation/Tab Switch**: `HapticFeedback.selectionClick()`

### Package
- Gunakan `flutter/services.dart` — `HapticFeedback` class (built-in, tidak perlu package tambahan)

---

## 10. Dark Mode

### Setup
- `AppTheme.darkTheme` sudah ada.
- Aktifkan via `themeMode: ThemeMode.system` di `app.dart` (auto follow system).
- Jika ingin toggle manual, buat `ThemeCubit` di `core/`.

### Theme Structure
- `AppTheme.lightTheme` — terang
- `AppTheme.darkTheme` — gelap
- `AppTheme` — factory method untuk `ThemeData`

### Best Practice
- Gunakan `Theme.of(context)` untuk akses warna/style saat ini
- Jangan hardcode warna — selalu refer ke `AppColors` atau `Theme.of(context).colorScheme`

---

## 11. Testing

### Framework
- **Unit Test**: `flutter_test` (built-in)
- **Cubit Test**: `bloc_test` package
- **Mocking**: `mocktail` package

### Test Structure
```
test/
├── core/
│   └── utils/
│       └── result_test.dart
└── features/
    └── <feature>/
        ├── data/
        │   └── repositories/
        │       └── <feature>_repository_test.dart
        └── presentation/
            └── bloc/
                └── <feature>_cubit_test.dart
```

### Contoh Cubit Test
```dart
blocTest<<Feature>Cubit, <Feature>State>(
  'emits [Loading, Loaded] when load data succeeds',
  build: () {
    when(() => mockRepository.getData(any())).thenAnswer(
      (_) async => Success(mockData),
    );
    return <Feature>Cubit(mockRepository);
  },
  act: (cubit) => cubit.loadData(),
  expect: () => [
    <Feature>Loading(),
    <Feature>Loaded(mockData),
  ],
);
```

### Run Test
```bash
flutter test                    # Semua test
flutter test test/features/     # Per feature
flutter test --coverage         # Dengan coverage
```

---

## 12. Build Commands

```bash
flutter pub get                 # Install dependencies
flutter analyze                 # Zero issues target
flutter test                    # Run tests
flutter run                     # Development run
flutter build apk               # Build APK
flutter build ios               # Build iOS
```

---

## 13. Adding a New Feature

1. Buat folder `lib/features/<name>/` dengan struktur `data/`, `domain/`, `presentation/`.
2. Buat `<name>_injection.dart` untuk register repository & cubit.
3. Import injection di `lib/injection_container.dart`.
4. Tambahkan route di `lib/routing/app_routes.dart` + `app_router.dart`.
5. **Jangan lupa** export public API (pages/widgets) jika perlu diakses routing.
6. Buat test file di `test/features/<name>/`.

---

## 14. Naming Conventions

| Tipe | Format | Contoh |
|------|--------|--------|
| File | `snake_case.dart` | `dashboard_cubit.dart` |
| Class/Cubit | `PascalCase` | `DashboardCubit` |
| Variable | `camelCase` | `usageData` |
| Constant | `camelCase` | `primaryColor` |
| Enum Value | `camelCase` | `FilterType.weekly` |
| Route | `/snake_case` | `/dashboard` |
| Widget | `PascalCase` | `UsageChart` |

---

## 15. Common Pitfalls & Solutions

| Masalah | Solusi |
|---------|--------|
| `BlocProvider.of() called with a context that does not contain a Bloc` | Pastikan `BlocProvider` wrap widget yang memanggil `of()` |
| `get_it: Object/factory with type X is not registered` | Pastikan injection sudah dipanggil di `injection_container.dart` |
| Hot reload tidak update state | Restart app (hot reload tidak update Cubit state) |
| Chart tidak tampil | Pastikan parent widget punya ukuran (SizedBox/Container) |
| Route not found | Cek route name di `AppRoutes` dan `app_router.dart` |
| Import circular dependency | Pindahkan shared logic ke `core/` |

---

## 16. Git Workflow

### Branch Strategy
- `main` — production ready
- `develop` — development branch
- `feature/<nama>` — feature branch (e.g., `feature/dashboard-chart`)

### Commit Message Format
```
<type>(<scope>): <description>

feat(dashboard): add weekly/monthly filter chips
fix(payment): resolve QR code rendering issue
docs(readme): update setup instructions
```

### Types
- `feat`: Fitur baru
- `fix`: Bug fix
- `docs`: Dokumentasi
- `style`: Formatting, missing semi colons, etc
- `refactor`: Refactoring code
- `test`: Adding tests
- `chore`: Maintenance, build process, etc

---

## 17. Code Review Checklist

- [ ] Import rules diikuti (feature tidak import feature lain)
- [ ] Cubit state handling lengkap (loading, loaded, error)
- [ ] Mock data realistis dan sesuai konteks target user
- [ ] Haptic feedback dipakai di interaksi penting
- [ ] Dark mode compatible (tidak ada hardcode warna)
- [ ] Test coverage untuk Cubit dan Repository
- [ ] `flutter analyze` zero issues
- [ ] Tidak ada hardcoded magic numbers
- [ ] Reusable widgets dipakai (AppButton, dll)
- [ ] Route sudah ditambahkan di `AppRoutes` dan `app_router.dart`

---

## 18. Onboarding Steps (Setup dari Nol)

1. **Install Flutter SDK** — https://flutter.dev/docs/get-started/install
2. **Clone repo** — `git clone <repo-url>`
3. **Install dependencies** — `flutter pub get`
4. **Setup assets manual** — download file yang diperlukan
5. **Run app** — `flutter run`
6. **Verify** — `flutter analyze` dan `flutter test` harus pass

---

## 19. Decision Log

| Keputusan | Alasan | Tanggal |
|-----------|--------|---------|
| `flutter_bloc` over `provider` | Lebih structured, scalable, boilerplate worth it | - |
| `get_it` over `provider` for DI | Service locator lebih simple untuk project ini | - |
| `go_router` over `navigator 2.0` | API lebih clean, declarative routing | - |
| `Result<T>` pattern over exceptions | Explicit error handling, type safe | - |

---

## 20. User Intent & History

- **<Frontend only / Full stack / dll>** — <Deskripsi scope project>
- **Fokus utama**: best practice structure, clean code, dan animasi/UI yang polished.

## Note

- Sesuaikan design dengan konteks lokal (mata uang, nama, format tanggal, dll).
- Jika tidak ada data, buat mock data yang realistis.
- Gunakan MCP/tools yang tersedia untuk research jika diperlukan.
