# AGENTS.md — TKR Customer SuperApp

> Dokumen ini berisi konteks penting untuk AI agent yang bekerja pada project ini.
read: DESIGN_References.md for design that i want, i already put the design there, for other design i will provide later in the next sessions.

penting! design UI berbahasa inggris, namun harus ubah ke bahasa indonesia
---

## 1. Project Overview

| Item | Value |
|------|-------|
| **Nama** | TKR Customer SuperApp |
| **Tipe** | Flutter Portfolio App (Frontend Only) |
| **Fokus** | Visualisasi Data & B2C Self-Service |
| **Data** | **MOCK ONLY** — tidak ada backend/API real |
| **Target Platform** | Mobile (Portrait), optionally responsive tablet |

### 3 Fitur Utama
1. **Interactive Usage Dashboard** — Grafik pemakaian air (mingguan/bulanan) pakai `fl_chart`.
2. **Mock QRIS Payment** — BottomSheet QR Code + animasi Lottie sukses + haptic feedback.
3. **Smart Meter Scanner UI** — Mock kamera interface dengan overlay scan, flash effect, dan haptic feedback.

---

## 2. Architecture & Stack

### Pattern
- **Clean Architecture + Feature-First**
- Setiap feature punya folder sendiri: `data/`, `domain/`, `presentation/`

### State Management
- **`flutter_bloc` (Cubit)** — dipakai di semua feature.
- Bloc/Cubit file ada di `features/<name>/presentation/bloc/`

### Dependency Injection
- **`get_it`** (service locator pattern)
- Register di `lib/features/<feature>/<feature>_injection.dart`
- Global setup di `lib/injection_container.dart`

### Routing
- **`go_router`** (declarative routing)
- Definisi route di `lib/routing/app_routes.dart`
- Router config di `lib/routing/app_router.dart`

### Result Pattern
- Pakai sealed class `Result<T>` (`Success`, `Error`) di `lib/core/utils/result.dart`
- Repository selalu return `Future<Result<T>>`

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
    └── scanner/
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

---

## 8. Testing

- Test file: `test/widget_test.dart`
- Saat ini hanya smoke test app launch.
- Jika menambah unit test Cubit, gunakan `bloc_test` package (belum di-install).

---

## 9. Development Notes

### Build Commands
```bash
flutter pub get
flutter analyze        # Zero issues target
flutter test
```

### Adding a New Feature
1. Buat folder `lib/features/<name>/` dengan struktur `data/`, `domain/`, `presentation/`.
2. Buat `<name>_injection.dart` untuk register repository & cubit.
3. Import injection di `lib/injection_container.dart`.
4. Tambahkan route di `lib/routing/app_routes.dart` + `app_router.dart`.
5. **Jangan lupa** export public API (pages/widgets) jika perlu diakses routing.

### Dark Mode
- `AppTheme.darkTheme` sudah ada.
- Aktifkan via `themeMode: ThemeMode.system` di `app.dart` (auto follow system).
- Jika ingin toggle manual, buat ThemeCubit di `core/`.

---

## 10. User Intent & History

- **Frontend only** — semua repository adalah mock.
- User sudah punya design HTML/CSS dan akan membagikannya di chat berikutnya untuk diimplementasikan ke Flutter.
- Fokus utama: best practice structure, clean code, dan animasi/UI yang polished.

## Note

adjust design if needed, for example in the design are using USD, use IDR/indonesian style, if mock email using john doe use indonesian name instead etc, if you don't know do research, USE MCP that available.

if there's no data, create mock data!
