# Berkontribusi ke tenkeyoho

Terima kasih sudah mau membantu. Proyek ini aplikasi Flutter lama (2022)
yang sedang diaudit dan dirapikan bertahap.

## Sebelum mulai

1. Baca `README.md` (status, prasyarat, cara menjalankan) dan
   `AGENTS.md` (aturan secret dan bukti).
2. Kunci API Weatherbit disediakan lewat
   `--dart-define=WEATHERBIT_API_KEY=...`; jangan pernah commit kunci.
3. Constraint SDK masih Dart 2 (`pubspec.yaml`); bila toolchain Anda
   Dart 3, build mungkin gagal — itu temuan yang diketahui, lihat issue
   migrasi yang terbuka.

## Issue

Pakai template yang tersedia (bug, usulan fitur, audit). Semua issue
wajib bukti yang bisa dicek ulang: path file + nomor baris, output
perintah, langkah reproduksi, atau hash commit. Klaim tanpa bukti akan
diminta dilengkapi. Jangan tempel nilai secret/token apa pun.

## Pull request

- Satu PR satu tema; jelaskan dampak dan cara verifikasinya.
- Sertakan hasil `flutter analyze` dan `flutter test` bila bisa
  dijalankan; bila tidak bisa, tulis terus terang belum terverifikasi
  beserta sebabnya.
- Jangan mengubah lisensi, applicationId/bundle ID, atau signing tanpa
  keputusan pemilik repo di issue terkait.

Lihat juga `CODE_OF_CONDUCT.md` dan `SECURITY.md` (pelaporan kerentanan jangan lewat issue berisi secret).
