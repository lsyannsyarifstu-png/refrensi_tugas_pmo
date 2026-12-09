# Foresta Adventure — Mobile App (Flutter) & Restful API (CodeIgniter 4 + MySQL)

Proyek aplikasi penyewaan alat camping & outdoor **Foresta Adventure** yang disusun menggunakan arsitektur dan sintaks sesuai Modul Praktikum Mobile Programming (Flutter + CodeIgniter 4 Restful API + MySQL).

## Struktur Folder
- `database/foresta_adventure.sql` — Skema database MySQL (`member`, `member_token`, `produk`, `pemesanan`, `simpan`) beserta data awal.
- `foresta_api/` — Kode backend Restful API CodeIgniter 4 (`Models`, `Controllers`, `Routes.php`, `Database.php`).
- `foresta_app/` — Kode aplikasi mobile Flutter (`lib/model/`, `lib/helpers/`, `lib/bloc/`, `lib/widget/`, `lib/ui/`).

## Cara Menjalankan Backend & Database (XAMPP)
1. Jalankan **Apache** dan **MySQL** di XAMPP Control Panel.
2. Buka `http://localhost/phpmyadmin`, buat database `foresta_adventure` lalu import file `database/foresta_adventure.sql`.
3. Pasang framework CodeIgniter 4 pada folder `foresta_api` (atau salin folder `app/` ke proyek CI4 starter Anda).
4. Endpoint API untuk Android Emulator: `http://10.0.2.2/projek_pmo/foresta_api/public`.

## Cara Menjalankan & Build APK (Flutter)
1. Pastikan **Flutter SDK** dan **Android SDK** sudah terpasang di komputer Anda.
2. Masuk ke folder `foresta_app`:
   ```bash
   cd foresta_app
   flutter pub get
   flutter run
   ```
3. Untuk menghasilkan file `.apk`:
   ```bash
   flutter build apk --release
   ```
   Hasil APK akan berada di `foresta_app/build/app/outputs/flutter-apk/app-release.apk`.

> **Catatan Mode Offline/Demo:** Apabila server XAMPP belum dijalankan, aplikasi Flutter tetap dapat dijalankan dan diuji seluruh alur halamannya menggunakan data demo bawaan (`MockData`), akun demo `ananda@foresta.id` / `Foresta123`, dan kode OTP `123456`.
