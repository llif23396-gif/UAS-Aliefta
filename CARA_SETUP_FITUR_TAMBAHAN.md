# TravelKu - Cara Setup Fitur Tambahan (Kriteria 5-10)

Dokumen ini menjelaskan cara menjalankan fitur tambahan yang baru ditambahkan pada aplikasi **TravelKu**:

5. Local Storage (SQLite)
6. Widget Form (Booking)
7. REST API (REST Countries)
8. Camera (Foto + Video)
9. GPS & Location
10. Security API Call (Bearer Token)

---

## 1. Ambil dependency

Dari folder proyek, jalankan:

```bash
flutter pub get
```

Dependency yang dipakai (sudah ada di `pubspec.yaml`):

- `sqflite` - database lokal SQLite (HP)
- `path` - lokasi file database
- `http` - pemanggilan REST API
- `image_picker` - ambil foto & rekam video
- `video_player` - memutar video
- `geolocator` - GPS / lokasi pengguna
- `flutter_map` + `latlong2` - peta interaktif

> Catatan: aplikasi TIDAK memakai `sqflite_common_ffi_web`. Di Web penyimpanan otomatis memakai `localStorage`, jadi tidak perlu berkas WASM apa pun.

## 2. Izin (Android)

Izin berikut sudah ditambahkan di `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.CAMERA"/>
```

## 3. Menjalankan aplikasi

### a. Di HP / Emulator (disarankan - semua fitur aktif, data pakai SQLite)

```bash
flutter run
```

### b. Di Chrome / Web

```bash
flutter run -d chrome --web-port=8080
```

> PENTING: di Web, data disimpan di `localStorage` yang terikat pada alamat + PORT. Jika `flutter run` memakai port acak yang berganti-ganti, data seolah "hilang". Gunakan `--web-port=8080` agar port tetap sama, atau jalankan di HP/emulator supaya data benar-benar permanen.

## 4. Cara menguji tiap fitur

| Fitur | Cara uji |
|-------|----------|
| 5. Local Storage | Buka tab **Booking**, isi data, konfirmasi. Lihat di tab **Tersimpan** (Booking Saya). Tutup & buka lagi aplikasi - data tetap ada. |
| 6. Widget Form | Di tab **Booking**, coba konfirmasi dengan kolom kosong - muncul pesan validasi. |
| 7. REST API | Buka tab **Online**, cari negara (mis. "Indonesia"). Data negara dari internet tampil lengkap dengan bendera. |
| 8. Camera | Buka tab **Kamera**, ambil foto atau rekam video. |
| 9. GPS | Buka tab **Peta**, tekan tombol "Lokasi Saya" - peta bergerak ke posisi Anda. |
| 10. Security API | Di tab **Online** bagian API Aman, coba tanpa token (401) dan dengan token (200). |

Token keamanan yang dipakai: `TRAVEL-SECRET-2301111110001`

---

Disusun untuk: **ALIEFTA LINTANG WIHANTARI - 2301111110001**
