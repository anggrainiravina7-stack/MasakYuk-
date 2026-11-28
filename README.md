# Masak Apa Hari Ini? (MasakYuk) 🍳

Aplikasi mobile Android berbasis **Flutter & Dart** yang dirancang khusus untuk **mahasiswa dan anak kos**. Aplikasi ini membantu menentukan menu makanan sehari-hari yang hemat, lezat, cepat dimasak, bergizi, dan dapat dimasak menggunakan peralatan minim seperti rice cooker atau wajan sederhana.

---

## 🌟 Fitur Unggulan

1. **Beranda & Rekomendasi Menu Hari Ini**
   - Rekomendasi menu harian yang berganti secara dinamis.
   - Tombol filter cepat: **Semua**, **Kilat (< 15 Menit)**, **Menu Hemat < Rp 10.000**, dan **Bisa Rice Cooker**.
   - Kategori makanan populer lengkap dengan ikon menarik.
   - Carousel menu super hemat penyelamat tanggal tua.

2. **Fitur Pencarian Resep Lengkap**
   - Pencarian real-time berdasarkan nama masakan, bahan, deskripsi, atau tag.
   - Filter multi-kriteria:
     - Kategori (Telur, Tahu, Tempe, Mie, Nasi, Sayur, Ayam, Ikan).
     - Batas anggaran belanja (< Rp 10.000, < Rp 15.000, Bebas).
     - Batas waktu memasak (< 15 menit, < 25 menit, Bebas).
     - Tingkat kesulitan (Mudah, Sedang).

3. **Kategori Makanan Khusus Anak Kos**
   - **Olahan Telur**: Balado, Kecap, Omelet Sayur, Sup Pita Telur.
   - **Tahu & Tempe**: Orek Tempe Manis Kering, Tempe Mendoan, Tahu Cabe Garam Krispi, Tahu Telur Saus Kecap.
   - **Serba Mie**: Mie Dok-Dok Kuah Nyemek Ala Burjo, Bihun Goreng Kecap.
   - **Nasi & Rice Cooker**: Nasi Goreng Kampung, Nasi Liwet Sunda Rice Cooker.
   - **Sayur Sehat Hemat**: Tumis Kangkung, Sayur Bening Bayam Jagung, Capcay Sederhana.
   - **Ayam & Ikan**: Ayam Kecap Mentega, Ayam Suwir Kemangi, Sarden Kaleng Tumis Tomat.

4. **Detail Resep Interaktif**
   - **Hero Visual**: Tampilan modern, waktu memasak, porsi, estimasi biaya, dan tingkat kesulitan.
   - **🛒 Checklist Bahan Interaktif**: Anak kos dapat mencentang bahan yang sudah dimiliki atau dibeli.
   - **👨‍🍳 Panduan Langkah Bertahap**: Langkah memasak dengan checklist selesai bertahap.
   - **💡 Tips & Trik Anak Kos**: Trik memasak tanpa kompor, cara menyimpan bumbu tanpa kulkas, dan alternatif bahan murah.

5. **Dapur & Kulkas Kos (Rekomendasi Berdasarkan Bahan)**
   - Pilih bahan yang saat ini kamu punya di kamar kos (misal: Telur, Bawang, Cabai, Kecap, Mie).
   - Dilengkapi tombol cepat *Starter Pack Bahan Kos*.
   - Algoritma pencocokan pintar (% match) yang mengelompokkan:
     - 🟢 **Bisa Langsung Masak (100% Cocok)**: Tanpa perlu belanja lagi!
     - 🟡 **Kurang 1-2 Bahan**: Rekomendasi jika kamu ingin belanja sedikit di warung dekat kos.

6. **Favorit (Penyimpanan Resep Lokal)**
   - Simpan resep favorit dengan satu ketukan ikon hati.
   - Tersimpan secara persisten di penyimpanan perangkat (`SharedPreferences`).
   - Dilengkapi indikator jumlah favorit di bar navigasi dan opsi hapus semua.

7. **Desain Modern & Responsif**
   - Tema warna segar: *Teal/Emerald Green* & *Warm Amber*.
   - Seluruh teks dan panduan menggunakan Bahasa Indonesia yang ramah dan mudah dipahami.
   - Tata letak responsif untuk berbagai ukuran layar Android (smartphone & tablet).

---

## 📁 Struktur Folder Proyek

```
masak-apa-hari-ini-expo/
├── android/                   # Konfigurasi native Android (Gradle, Manifest, Icons)
│   └── app/src/main/
│       ├── AndroidManifest.xml # Label aplikasi "Masak Apa Hari Ini?"
│       └── kotlin/com/masakyuk/app/masak_yuk/MainActivity.kt
├── lib/
│   ├── data/
│   │   └── recipe_data.dart   # Dataset resep nusantara hemat & daftar bahan kos
│   ├── models/
│   │   └── recipe.dart        # Model data Recipe & IngredientItem
│   ├── screens/
│   │   ├── main_navigation_screen.dart # Navigasi 4 tab utama
│   │   ├── home_screen.dart            # Beranda & rekomendasi menu
│   │   ├── search_screen.dart          # Pencarian & filter resep
│   │   ├── pantry_screen.dart          # Rekomendasi berdasarkan bahan kos
│   │   ├── favorites_screen.dart       # Daftar resep favorit tersimpan
│   │   ├── recipe_detail_screen.dart   # Detail bahan & langkah interaktif
│   │   └── category_recipes_screen.dart# Resep per kategori & sorting
│   ├── services/
│   │   └── favorites_service.dart      # Layanan penyimpanan lokal (SharedPreferences)
│   ├── theme/
│   │   └── app_theme.dart     # Tema Material 3 modern, warna, & tipografi
│   └── main.dart              # Entry point aplikasi MasakYuk
├── test/
│   └── widget_test.dart       # Pengujian widget Flutter
├── pubspec.yaml               # Konfigurasi dependensi Flutter
└── README.md
```

---

## 🚀 Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang di komputer Anda.

1. **Unduh dependensi**:
   ```bash
   flutter pub get
   ```

2. **Jalankan analisis kode** (memastikan 0 issue):
   ```bash
   flutter analyze
   ```

3. **Jalankan pengujian**:
   ```bash
   flutter test
   ```

4. **Jalankan aplikasi di perangkat atau emulator Android**:
   ```bash
   flutter run
   ```

5. **Build APK Release untuk Android**:
   ```bash
   flutter build apk --release
   ```
   File APK siap instal akan berada di folder `build/app/outputs/flutter-apk/app-release.apk`.
