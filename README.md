# water_app — TKR Customer SuperApp

> ⚠️ **Frontend-Only (Mock Data)** — Aplikasi ini adalah implementasi frontend lengkap tanpa backend. Semua data disimulasikan menggunakan mock repository dengan `Future.delayed()`.

---

## Tentang Aplikasi

**TKR Customer SuperApp** adalah aplikasi mobile B2C untuk pelanggan PDAM. Aplikasi ini mendemonstrasikan implementasi arsitektur Flutter yang production-ready dengan fokus pada:

- **Visualisasi Data** — Grafik pemakaian air interaktif
- **Self-Service Pembayaran** — QRIS mock payment dengan animasi
- **Smart Meter Scanner** — UI simulasi pembacaan meter
- **Customer Support** — Fitur bantuan dan riwayat pembayaran

---

## Fitur Utama

### 📊 Interactive Usage Dashboard
Grafik pemakaian air menggunakan `fl_chart`:
- Bar chart interaktif (mingguan/bulanan)
- Filter chip untuk switch periode
- Info pemakaian dan biaya tagihan
- Navigasi cepat ke pembayaran dan scanner

### 💳 Mock QRIS Payment
Simulasi pembayaran tagihan air:
- BottomSheet QR Code (generate via `qr_flutter`)
- Animasi sukses dengan haptic feedback
- Status pembayaran real-time (mock)
- Riwayat pembayaran tersimpan lokal

### 📷 Smart Meter Scanner UI
Mock kamera interface untuk pembacaan meter:
- Overlay scan dengan corner markers
- Flash effect saat capture
- 3-phase state: capturing → processing → success/error
- Haptic feedback (`heavyImpact`) saat capture

### 📋 Payment History
Riwayat pembayaran pelanggan:
- List tagihan dengan status (lunas/belum)
- Filter berdasarkan bulan/tahun
- Detail pembayaran per transaksi

### 👤 Customer Profile
Profil pelanggan dengan:
- Info akun dan nomor pelanggan
- Water wave banner di header
- Statistik pemakaian
- Pengaturan akun

### 🎧 Customer Support
Fitur bantuan pelanggan:
- FAQ dan kontak layanan
- Submit tiket bantuan
- Riwayat interaksi support

---

## Tech Stack

| Kategori | Teknologi |
|----------|-----------|
| **Framework** | Flutter (Dart 3.5+) |
| **State Management** | `flutter_bloc` (Cubit pattern) |
| **Navigation** | `go_router` (declarative routing) |
| **Dependency Injection** | `get_it` (service locator) |
| **Charts** | `fl_chart` |
| **QR Code** | `qr_flutter` |
| **Local Storage** | `shared_preferences` |
| **Testing** | `mocktail`, `flutter_test` |

---

## Architecture

**Clean Architecture + Feature-First**

```
lib/
├── core/                    # Shared utilities, widgets, constants
├── features/
│   ├── auth/               # Login & authentication
│   ├── dashboard/          # Usage chart & overview
│   ├── payment/            # QRIS payment flow
│   ├── payment_history/    # Payment history list
│   ├── scanner/            # Smart meter scanner UI
│   ├── profile/            # Customer profile
│   └── support/            # Customer support
└── routing/                 # go_router configuration
```

Setiap feature memiliki struktur:
```
feature/
├── data/
│   ├── models/             # Data models & JSON serialization
│   └── repositories/       # Repository implementations (mock)
├── domain/
│   ├── entities/           # Business entities
│   └── repositories/       # Repository interfaces
└── presentation/
    ├── bloc/               # Cubit & State classes
    ├── pages/              # UI pages
    └── widgets/            # Reusable feature widgets
```

---

## Mock Data Strategy

Aplikasi ini **tidak memiliki backend**. Semua data disimulasikan:

- **Repository mock** — Data dummy realistis (nama Indonesia, alamat Surabaya, format IDR)
- **`Future.delayed()`** — Simulasi network latency (300ms - 1s)
- **`shared_preferences`** — Penyimpanan lokal untuk payment history
- **`Result<T>` pattern** — Explicit error handling dengan sealed class

---

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Analyze code
flutter analyze

# Run tests
flutter test

# Build APK
flutter build apk
```

---

## License

Internal project — not for public distribution.
