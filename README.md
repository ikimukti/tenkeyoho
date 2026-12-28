# Tenkeyoho — Weather Forecast For You

Aplikasi Flutter ramalan cuaca harian untuk membantu memprediksi cuaca
sehari-hari: cuaca di lokasi pengguna, daftar kota Indonesia dan dunia,
detail ramalan beberapa hari, dan pencarian kota/negara.

Data cuaca diambil dari API [Weatherbit](https://www.weatherbit.io/)
(`api.weatherbit.io/v2.0/forecast/daily`). Latar layar berubah mengikuti
deskripsi kondisi cuaca.

## Status

Proyek lama (dibuat 2022, paket Dart bernama `tenkoyoho2`) dan belum
dimodernisasi: `pubspec.yaml` masih mengunci Dart `>=2.16.2 <3.0.0`, jadi
toolchain Flutter/Dart 3 saat ini **belum terverifikasi** bisa
membangunnya. Lihat issue terbuka untuk rencana migrasi, CI, dan rilis.

## Menjalankan

Prasyarat: Flutter SDK yang kompatibel dengan constraint di
`pubspec.yaml` (era Flutter 2.10 / Dart 2.16; belum terverifikasi di
toolchain yang lebih baru).

Kunci API Weatherbit **tidak** disimpan di repo. Sediakan saat run/build:

```sh
flutter pub get
flutter run --dart-define=WEATHERBIT_API_KEY=<kunci-weatherbit-anda>
```

Tanpa kunci itu permintaan cuaca akan gagal dan aplikasi menampilkan
keadaan kosong/loading. Catatan: `--dart-define` hanya menjauhkan kunci
dari repo; kunci tetap bisa diekstrak dari aplikasi klien yang
didistribusikan. Untuk distribusi publik, pindahkan panggilan Weatherbit
ke backend/proxy milik sendiri (lihat issue keamanan).

Perintah lain (belum terverifikasi ulang pada toolchain modern):

```sh
flutter analyze
flutter test
flutter build apk --dart-define=WEATHERBIT_API_KEY=<kunci-weatherbit-anda>
```

## Struktur

- `lib/main.dart` — entry point, registrasi Provider, rute.
- `lib/screen/` — layar beranda, Indonesia, dunia, detail, pencarian,
  beserta viewmodel-nya.
- `lib/model/` — model cuaca, klien API Weatherbit, data statis
  (pemetaan kondisi cuaca ke gambar latar, daftar negara/kota).
- `lib/service/location_service.dart` — lokasi perangkat + reverse
  geocoding.
- `lib/helper/db/`, `lib/model/db_manager/` — cache SQLite (saat ini
  tidak dikonsumsi layar mana pun; lihat issue terkait).
- `assets/` — gambar latar kondisi cuaca (ukuran total besar; sebagian
  referensi di `lib/model/data/static_data.dart` belum ada file-nya).
- `test/` — widget test layar pencarian dan unit test model.

## Izin & privasi

Aplikasi meminta izin lokasi (Android: coarse + fine; iOS: when-in-use)
untuk cuaca setempat dan mengirim koordinat ke Weatherbit untuk ramalan.
Reverse geocoding memakai layanan platform.

## Lisensi

MIT — lihat [LICENSE](LICENSE). Copyright (c) 2022 ikimukti.
