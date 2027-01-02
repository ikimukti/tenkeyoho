# Kesiapan rilis tenkeyoho

## Matriks platform

| Platform | Status | Catatan |
|---|---|---|
| Android | utama | toolchain modern (Gradle 9.5/AGP 9.3.1/Kotlin 2.4.20) |
| iOS | folder ada | deployment target 13.0, `PrivacyInfo.xcprivacy` dasar; belum terbukti build di macOS |
| Web | folder ada | identitas Tenkoyoho; bootstrap service worker lama |
| Windows | folder ada | metadata masih nama paket `tenkoyoho2` |
| Linux/macOS | tidak ada | di luar cakupan sampai diputuskan pemilik |

## Keputusan pemilik yang masih menunggu (issue #10/#19)

1. `applicationId` Android final (sekarang `com.example.tenkoyoho2`) dan
   bundle ID iOS final — tidak bisa diganti sesudah terbit store.
2. Signing release Android dari `key.properties` di luar repo
   (sekarang debug signing; pola gitignore sudah ada) dan
   DEVELOPMENT_TEAM iOS.
3. Nama produk final untuk store, privacy policy URL, metadata store,
   adaptive icon, minify/shrink release.
4. Nasib cache SQLite (issue #7): dipakai dengan retensi/backup rules
   atau dihapus beserta `sqflite`/`path`. Saat ini DbManager tidak
   lagi didaftarkan di startup dan serialisasi `wdata` JSON sudah
   diperbaiki, tetapi fitur cache belum dikonsumsi layar mana pun.
5. Kompresi/resize aset latar 53 MB (issue #9): pemetaan latar kini
   hanya menunjuk berkas yang ada, tetapi ukuran bundle belum turun.

## Build (belum terverifikasi rilis store)

```sh
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build apk --release --dart-define=WEATHERBIT_API_KEY=<kunci>
```

Kunci Weatherbit hanya lewat `--dart-define`, tidak pernah di-commit.
