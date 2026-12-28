# Tema Flutter ELMA

Tema dan komponen untuk desain baru ELMA (gaya soft 3D). Tidak memakai paket tambahan dari pub.dev.

Kebutuhan: Flutter 3.16 / Dart 3.2 atau lebih baru.

> **Status:** sintaks sudah diperiksa, tetapi kode ini belum pernah dikompilasi. Jalankan `flutter analyze` sebelum dipakai, lalu laporkan pesan kesalahannya lewat tab Issues di repositori ini.

## Isi

| Berkas | Fungsi |
|---|---|
| `lib/theme/app_theme.dart` | Warna, gradasi, bayangan, radius, jarak, huruf, dan `ThemeData` |
| `lib/widgets/elma_widgets.dart` | Kartu, tombol, label, kolom isian, navigasi, pita krisis |
| `lib/contoh_komponen.dart` | Halaman contoh berisi hampir semua komponen |
| `assets/fonts/` | Huruf DM Sans (400, 500, 700) dan lisensinya |
| `assets/images/elma-mark-3d.png` | Maskot ELMA |
| `pubspec_tambahan.yaml` | Potongan yang disalin ke `pubspec.yaml` |

## Cara memasang

1. Unduh berkas ini (**Code > Download ZIP**), lalu buat branch baru di proyek aplikasi ELMA.
2. Salin folder `lib` dan `assets` ke proyek. Kalau sudah ada `lib/theme/app_theme.dart`, jangan ditimpa: ganti nama berkas ini, lalu sesuaikan import di `elma_widgets.dart`.
3. Gabungkan isi `pubspec_tambahan.yaml` ke bagian `flutter:` di `pubspec.yaml`, lalu jalankan `flutter pub get`.
4. Cek hasilnya: `flutter analyze`, lalu `flutter run -t lib/contoh_komponen.dart`.
5. Pasang di aplikasi:

```dart
MaterialApp(
  theme: AppTheme.light,
  home: const BerandaPage(),
);
```

## Kerangka halaman

```dart
Scaffold(
  body: ElmaBackground(
    child: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(ElmaSpacing.lg),
        children: [
          const ElmaTopBar(title: 'Riwayat skrining'),
          const SizedBox(height: ElmaSpacing.md),
          ElmaCard(child: Text('Isi kartu')),
          const SizedBox(height: ElmaSpacing.md),
          ElmaButton(label: 'Skrining lagi', onPressed: mulaiSkrining),
        ],
      ),
    ),
  ),
);
```

## Komponen untuk tiap bagian desain

| Di desain | Pakai |
|---|---|
| Kartu putih | `ElmaCard` |
| Kartu hijau utama | `ElmaHeroCard` |
| Tombol hijau, hijau muda, putih, merah | `ElmaButton` dengan `kind: primary / soft / white / crisis` |
| Kotak ikon | `ElmaIconTile` |
| Label "Terindikasi", "Perlu perhatian" | `ElmaTag` |
| Filter "Semua", "Kecemasan" | `ElmaFilterChip` |
| Skor kecemasan dan stres | `ElmaScoreCard` |
| Pita 119 ext 8 | `ElmaCrisisBanner` |
| Bilah atas dan navigasi bawah | `ElmaTopBar`, `ElmaBottomNav` |
| Latar layar krisis | `ElmaBackground(crisis: true)` |
| Bentuk lain | `SoftSurface`, dasar semua komponen di atas |

## Aturan

- Ambil warna dari `ElmaColors`. Jangan menulis `Color(0xFF...)` di halaman.
- Merah hanya untuk hal yang berkaitan dengan krisis, pesan kesalahan, dan keluar akun.
- Satu `ElmaHeroCard` dan satu tombol `primary` di tiap layar.
- Kecemasan dan stres hanya "Terindikasi" atau "Tidak terindikasi". Tingkat ringan, sedang, berat hanya untuk depresi.
- Jangan menulis "instrumen DASS-21 tervalidasi". Pakai: "30 butir yang mengacu pada DSM-5, PPDGJ-III, dan DASS-21. Ini hasil skrining awal, bukan diagnosis."

## Layar krisis (kerjakan lebih dulu)

Jawaban "Ya" pada butir depresi nomor 10 harus membuka layar krisis, berapa pun skor totalnya. Pesan chat yang ditandai `CRISIS` oleh guardrail juga membuka layar yang sama. Tema ini hanya menyediakan tampilannya. Pemicunya perlu ditulis di alur skrining dan chat, lalu diuji dengan skor total rendah.

## Urutan pengerjaan yang disarankan

1. Pasang tema, lalu layar krisis beserta pemicunya.
2. Enam layar demo: onboarding, beranda, skrining, hasil, chat, krisis.
3. Layar lainnya.

Uji di HP sungguhan, termasuk dengan ukuran huruf sistem diperbesar.
