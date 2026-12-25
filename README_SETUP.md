# CatSkinAI Flutter Starter — Real Design

Starter ini mengikuti struktur desain yang diberikan:

1. Splash Screen
2. Beranda
3. Ambil Foto (custom camera preview)
4. Hasil Analisis
5. Detail Penyakit
6. Riwayat
7. Tentang Aplikasi
8. Pesan Error

## 1. Buat project Flutter kosong

```bash
flutter create catskin_ai
cd catskin_ai
```

Lalu salin isi starter ini ke root project:
- `lib/`
- `assets/`
- `pubspec.yaml`

## 2. Masukkan model MobileViT-XXS

Ambil file hasil eksperimen:

```text
mobilevit_xxs_final_float32.tflite
```

Rename/copy menjadi:

```text
assets/models/mobilevit_xxs.tflite
```

Model yang diintegrasikan diasumsikan:
- input `[1, 256, 256, 3]`
- RGB
- float32
- preprocessing `/255.0`
- output `[1,4]`
- urutan kelas: Flea, Health, Ringworm, Scabies

## 3. Android minimum SDK

`tflite_flutter 0.12.1` membutuhkan device Android minimum API 26.

Pada `android/app/build.gradle.kts`:

```kotlin
android {
    defaultConfig {
        minSdk = 26
    }
}
```

## 4. Permission Android

Pada `android/app/src/main/AndroidManifest.xml`, tambahkan sebelum `<application>`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
```

Untuk photo picker modern, `image_picker` menangani pemilihan media melalui API platform.
Kamera utama starter ini memakai package `camera`.

## 5. iOS (opsional)

Tambahkan pada `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>CatSkinAI membutuhkan kamera untuk mengambil foto kulit kucing.</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>CatSkinAI membutuhkan akses galeri untuk memilih foto kulit kucing.</string>
```

## 6. Install dependency

```bash
flutter pub get
```

## 7. Jalankan

Disarankan menggunakan device Android fisik:

```bash
flutter devices
flutter run
```

## 8. Alur aplikasi

```text
Splash
  ↓
Beranda
  ├─ Ambil Foto → Custom Camera
  └─ Pilih Galeri
          ↓
   Preprocessing 256×256 RGB /255
          ↓
   MobileViT-XXS TFLite
          ↓
   Hasil Analisis
      ├─ Detail Penyakit
      └─ Analisis Gambar Lain
          ↓
   Riwayat tersimpan lokal
```

## 9. Riwayat

Starter menggunakan:
- `shared_preferences` untuk metadata hasil;
- `path_provider` untuk menyimpan copy foto analisis di folder dokumen aplikasi.

Riwayat menyimpan:
- kelas prediksi
- confidence
- tanggal
- inference time
- path foto lokal

## 10. Catatan desain

Folder:

```text
design_reference/CatSkinAI_UI_Reference.png
```

berisi gambar referensi yang kamu upload.

Bagian hero pada Beranda saat ini menggunakan ilustrasi icon/paw agar project bisa langsung build
tanpa asset foto tambahan. Jika kamu ingin hasil lebih mirip mockup, ganti hero tersebut dengan
foto/ilustrasi kucing milikmu sendiri.

## 11. Pengukuran latency TA

`ResultScreen` menampilkan waktu `interpreter.run()` dalam milidetik.

Untuk hasil penelitian final jangan hanya memakai satu kali inference.
Nanti kita buat mode benchmark:
- warm-up
- 100 inference
- mean
- median
- P95

pada smartphone yang sama.

## 12. Disclaimer

Starter sengaja tidak memberi rekomendasi obat. Aplikasi diposisikan sebagai alat bantu skrining awal
dan edukasi, sesuai arah TA.
