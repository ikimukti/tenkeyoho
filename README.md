# Tenkeyoho — Weather Forecast For You

Aplikasi Flutter ramalan cuaca harian untuk membantu memprediksi cuaca
sehari-hari: cuaca di lokasi pengguna, daftar kota Indonesia dan dunia,
detail ramalan beberapa hari, dan pencarian kota/negara.

Data cuaca diambil dari API [Weatherbit](https://www.weatherbit.io/)
(`api.weatherbit.io/v2.0/forecast/daily`). Latar layar berubah mengikuti
deskripsi kondisi cuaca.

## Status

Proyek lama (dibuat 2022, paket Dart bernama `tenkoyoho2`) yang sudah
dimigrasi ke Dart 3 (`sdk: ">=3.5.0 <4.0.0"`, dio 5) dan terverifikasi
`flutter analyze` tanpa error, `flutter test`, dan `flutter build web`
di Flutter 3.50.4 / Dart 3.14.4. Toolchain Android sudah dimodernisasi
ke template Flutter saat ini (Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20,
Java 17, compile/target SDK 36, min SDK 24) dan
`flutter build apk --release` terverifikasi menghasilkan APK.
Signing rilis masih memakai debug key bawaan template; applicationId
final dan signing rilis adalah keputusan pemilik. Lihat issue terbuka
untuk CI dan rilis.

## Menjalankan

Prasyarat: Flutter SDK dengan Dart `>=3.5.0 <4.0.0` sesuai
`pubspec.yaml`.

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

Aplikasi meminta izin lokasi untuk cuaca setempat. Lokasi diambil dengan
akurasi kasar, koordinat dibulatkan 2 desimal (~1 km) sebelum dikirim ke
Weatherbit, dan tidak ada reverse-geocoding alamat lengkap. Font tidak
diunduh dari Google saat runtime; ikon cuaca dimuat dari Weatherbit
dengan kode ikon tervalidasi.

## Lisensi

MIT — lihat [LICENSE](LICENSE). Copyright (c) 2022 ikimukti.
