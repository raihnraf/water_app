# AGENTS.md — TKR Customer SuperApp

> Dokumen ini berisi konteks penting untuk AI agent yang bekerja pada project ini.
read: DESIGN_References.md for design that i want, i already put the design there, for other design i will provide later in the next sessions.

penting! design UI berbahasa inggris, namun harus ubah ke bahasa indonesia
---

## 1. Project Overview

| Item | Value |
|------|-------|
| **Nama** | TKR Portfolio — Customer SuperApp + Field Ops |
| **Tipe** | Flutter Portfolio App (Frontend Only) |
| **Fokus** | Visualisasi Data, B2C Self-Service, Pemetaan Spatial, Form Kompleks |
| **Data** | **MOCK ONLY** — tidak ada backend/API real |
| **Target Platform** | Mobile (Portrait), optionally responsive tablet |

### App 1: TKR Customer SuperApp (B2C)
1. **Interactive Usage Dashboard** — Grafik pemakaian air (mingguan/bulanan) pakai `fl_chart`.
2. **Mock QRIS Payment** — BottomSheet QR Code + animasi Lottie sukses + haptic feedback.
3. **Smart Meter Scanner UI** — Mock kamera interface dengan overlay scan, flash effect, dan haptic feedback.

### App 2: TKR Field Ops (Internal — Petugas Lapangan PDAM)
1. **Interactive Task Map** — Integrasi `maps_flutter` dengan custom marker untuk menandai lokasi pelanggan yang perlu dicatat meterannya atau lokasi pipa bocor.
2. **Swipe-to-Action List** — Daftar tugas harian (inspeksi/perbaikan) yang interaktif — swipe kiri untuk "Eskalasi", swipe kanan untuk "Selesai".
3. **Offline-First Form Validations** — Multi-step form (Stepper) untuk pelaporan kerusakan pipa di lapangan. Validasi input ketat + simulasi penyimpanan ke local storage (`hive` / `shared_preferences`) seolah-olah data menunggu sinyal internet untuk di-sync.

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
    ├── dashboard/
    ├── payment/
    ├── scanner/
    ├── task_map/
    ├── task_list/
    └── offline_form/
        ├── data/
        │   ├── models/         # Data models (extends entity)
        │   └── repositories/   # Mock implementations ONLY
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
└── animations/                 # Lottie JSON files (manual download!)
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
  fl_chart: ^0.69.0         # Charts (dashboard)
  lottie: ^3.1.3            # Animations (payment success)
  qr_flutter: ^4.1.0        # QR Code generation
  go_router: ^14.3.0        # Navigation
  get_it: ^7.7.0            # DI
  equatable: ^2.0.5         # Value equality
  intl: ^0.19.0             # Date/currency formatting
  maps_flutter: ^2.9.0      # Maps integration (field ops)
  hive: ^2.2.3              # Local storage (offline-first)
  hive_flutter: ^1.1.0      # Hive Flutter bindings
  shared_preferences: ^2.3.0 # Lightweight local storage

dev_dependencies:
  bloc_test: ^9.1.7         # Cubit/Bloc testing (belum di-install)
  mocktail: ^1.0.4          # Mocking untuk test
  flutter_test:
    sdk: flutter
```

---

## 5. Design System

### Colors (`lib/core/constants/app_colors.dart`)
- `primary`: `#0066CC`
- `secondary`: `#00BFA6`
- `accent`: `#FFA726`
- Light/Dark theme sudah fully setup di `AppTheme`.

### Typography
- Font default system (bisa diganti ke Inter/Poppins nanti).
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
File berikut **BELUM ADA** dan harus didownload/disiapkan manual:

| File | Tipe | Catatan |
|------|------|---------|
| `assets/animations/payment_success.json` | Lottie | Download dari [LottieFiles](https://lottiefiles.com/) (search "payment success" / "checkmark") |
| `assets/animations/loading.json` | Lottie | Optional — kalau muka pakai loading Lottie |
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

### Dashboard (`features/dashboard/`)
- **Entity**: `UsageData` (date, usage, cost)
- **Repo**: `MockDashboardRepositoryImpl` — random data 7 hari (weekly) / 30 hari (monthly)
- **Cubit**: `DashboardCubit` — load data + change filter (`FilterType.weekly/monthly`)
- **Widgets**: `FilterChips`, `UsageChart` (BarChart dari `fl_chart`)
- Navigasi ke Payment & Scanner via AppBar actions.

### Payment (`features/payment/`)
- **Entity**: `Bill` (id, customerName, period, amount, dueDate, isPaid)
- **Repo**: `MockPaymentRepositoryImpl` — static bill + delayed success
- **Cubit**: `PaymentCubit` — loadBill + pay
- **Widgets**:
  - `QrisBottomSheet` — show QRIS QR code (pakai `qr_flutter`)
  - `PaymentSuccessOverlay` — Lottie animation dialog (2 detik auto dismiss)
- Haptic feedback pada tombol confirm.

### Scanner (`features/scanner/`)
- **Entity**: `ScanResult` (meterId, currentReading, timestamp)
- **Repo**: `MockScannerRepositoryImpl` — random meter ID + reading
- **Cubit**: `ScannerCubit` — captureAndSubmit (3 phase: capturing → processing → success/error)
- **Widgets**:
  - `CameraOverlay` — container dengan border + corner markers
  - `FlashEffect` — `AnimatedOpacity` white overlay (flash saat capture)
- Haptic feedback (`heavyImpact`) saat capture.
- Ini adalah **mock UI** — tidak pakai kamera device beneran.

### Task Map (`features/task_map/`)
- **Entity**: `TaskLocation` (id, name, lat, lng, type, status, priority)
- **Repo**: `MockTaskMapRepositoryImpl` — static list of 10-15 mock locations
- **Cubit**: `TaskMapCubit` — loadLocations + selectMarker + filterByType
- **Widgets**:
  - `CustomMarker` — icon berbeda untuk "meter reading" vs "pipe leak"
  - `LocationInfoSheet` — bottom sheet info saat marker diklik
- Custom marker pakai `BitmapDescriptor.fromAssetImage` atau `BitmapDescriptor.fromBytes`.
- Gunakan `CameraPosition` awal yang fokus pada area mock (misal: Surabaya).

### Task List (`features/task_list/`)
- **Entity**: `Task` (id, title, description, type, status, assignedTo, dueDate, location)
- **Repo**: `MockTaskListRepositoryImpl` — 8-12 tugas harian dengan status berbeda
- **Cubit**: `TaskListCubit` — loadTasks + escalateTask + completeTask
- **Widgets**:
  - `SwipeableTaskTile` — ListTile dengan Dismissible (kiri=escalate, kanan=complete)
  - `TaskStatusBadge` — badge warna berbeda per status (pending, in-progress, escalated, completed)
- Swipe kiri: `Dismissible` dengan background merah + icon "Eskalasi".
- Swipe kanan: `Dismissible` dengan background hijau + icon "Selesai".
- Haptic feedback saat swipe berhasil.

### Offline Form (`features/offline_form/`)
- **Entity**: `PipeReport` (id, location, damageType, severity, description, photos, reportedBy, timestamp, syncStatus)
- **Repo**: `MockOfflineFormRepositoryImpl` — simpan ke `hive`/`shared_preferences` + simulasi sync delay
- **Cubit**: `OfflineFormCubit` — saveDraft + submitReport + syncPendingReports
- **Widgets**:
  - `MultiStepStepper` — Stepper widget dengan 3-4 langkah (Lokasi → Kerusakan → Detail → Review)
  - `ValidationFormField` — custom form field dengan error message + validator ketat
  - `SyncStatusIndicator` — indicator status sync (pending, syncing, synced)
- Validasi ketat: field wajib tidak boleh kosong, format GPS valid, foto minimal 1.
- Data disimpan ke local storage dengan status `pending` → simulasi sync saat "online".
- Haptic feedback saat submit dan sync berhasil.

---

## 8. Mock Data Strategy

### Prinsip
- Semua repository adalah **mock** — tidak ada network call
- Gunakan `Future.delayed()` untuk simulasi latency (300ms - 1s)
- Data dummy harus **realistis** dan **relevan** dengan konteks Indonesia

### Format Data Dummy
- **Nama**: Gunakan nama Indonesia (Budi Santoso, Siti Rahayu, dll)
- **Mata Uang**: IDR (Rp) dengan format `intl` — `NumberFormat.currency(locale: 'id_ID', symbol: 'Rp')`
- **Tanggal**: Format Indonesia — `dd MMM yyyy` atau `dd/MM/yyyy`
- **Alamat**: Gunakan format alamat Indonesia (Jl., RT/RW, Kelurahan, Kecamatan)
- **Email**: `nama@contoh.co.id` atau `nama@gmail.com`

### Contoh Mock Data
```dart
final mockBill = Bill(
  id: 'BILL-001',
  customerName: 'Budi Santoso',
  period: 'Maret 2024',
  amount: 150000,
  dueDate: DateTime(2024, 4, 15),
  isPaid: false,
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
- **Cubit Test**: `bloc_test` package (belum di-install)
- **Mocking**: `mocktail` package (belum di-install)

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
blocTest<DashboardCubit, DashboardState>(
  'emits [Loading, Loaded] when load data succeeds',
  build: () {
    when(() => mockRepository.getUsageData(any())).thenAnswer(
      (_) async => Success(mockData),
    );
    return DashboardCubit(mockRepository);
  },
  act: (cubit) => cubit.loadData(),
  expect: () => [
    DashboardLoading(),
    DashboardLoaded(mockData),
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
| `fl_chart` tidak tampil | Pastikan parent widget punya ukuran (SizedBox/Container) |
| Route not found | Cek route name di `AppRoutes` dan `app_router.dart` |
| Import circular dependency | Pindahkan shared logic ke `core/` |
| `maps_flutter` blank screen | Pastikan API key sudah diset di `AndroidManifest.xml` / `Info.plist` |
| Hive box not open | Pastikan `Hive.initFlutter()` dan `openBox()` dipanggil sebelum akses |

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
- [ ] Mock data realistis dan sesuai konteks Indonesia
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
4. **Setup assets manual** — download Lottie files (lihat section 6)
5. **Run app** — `flutter run`
6. **Verify** — `flutter analyze` dan `flutter test` harus pass

---

## 19. Decision Log

| Keputusan | Alasan | Tanggal |
|-----------|--------|---------|
| `flutter_bloc` over `provider` | Lebih structured, scalable, boilerplate worth it | - |
| `get_it` over `provider` for DI | Service locator lebih simple untuk project ini | - |
| `go_router` over `navigator 2.0` | API lebih clean, declarative routing | - |
| Mock only (no backend) | Portfolio app, fokus UI/UX | - |
| `fl_chart` over `charts_flutter` | Lebih customizable, community aktif | - |
| `Result<T>` pattern over exceptions | Explicit error handling, type safe | - |

---

## 20. User Intent & History

- **Frontend only** — semua repository adalah mock.
- User sudah punya design HTML/CSS dan akan membagikannya di chat berikutnya untuk diimplementasikan ke Flutter.
- Fokus utama: best practice structure, clean code, dan animasi/UI yang polished.

## Note

adjust design if needed, for example in the design are using USD, use IDR/indonesian style, if mock email using john doe use indonesian name instead etc, if you don't know do research, USE MCP that available.

if there's no data, create mock data!
