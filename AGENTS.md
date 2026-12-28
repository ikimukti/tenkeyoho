# AGENTS.md — tenkeyoho

Aplikasi Flutter ramalan cuaca (Weatherbit), proyek 2022, paket Dart
`tenkoyoho2`. Baca README.md untuk status dan cara menjalankan.

## Aturan kerja

- Jangan commit secret: kunci API Weatherbit hanya lewat
  `--dart-define=WEATHERBIT_API_KEY=...` saat run/build, tidak pernah
  ditulis di kode, issue, atau log. `.env`, `key.properties`, `*.jks`,
  dan `*.keystore` sudah di-`.gitignore` — jangan dilonggarkan.
- Constraint SDK masih Dart `>=2.16.2 <3.0.0`. Migrasi ke Dart 3 adalah
  perubahan besar tersendiri: lakukan bertahap dengan bukti
  `flutter analyze` + `flutter test`, jangan dicampur perbaikan lain.
- Perintah yang belum terbukti di toolchain saat ini ditulis sebagai
  belum terverifikasi, bukan diklaim jalan.
- Setiap temuan issue wajib bukti yang bisa dicek ulang: path file dan
  nomor baris, potongan output, atau hash commit. Nilai secret tidak
  pernah dikutip; sebut file/baris dan jenisnya saja.
- Aset di `assets/` berukuran besar; jangan menambah gambar latar baru
  tanpa kompresi/resize dan tanpa memastikan referensinya di
  `lib/model/data/static_data.dart` benar-benar ada.
- Keputusan produk (applicationId final, signing rilis, nasib cache
  SQLite, rotasi kunci API) milik pemilik repo; usulkan lewat issue,
  jangan dieksekusi sepihak.

## Peta kode

- `lib/screen/` layar + viewmodel (Provider/ChangeNotifier).
- `lib/model/api/` klien Weatherbit; `lib/model/weather_model.dart`
  parsing respons.
- `lib/service/location_service.dart` lokasi + geocoding.
- `test/` widget test pencarian, unit test model.
