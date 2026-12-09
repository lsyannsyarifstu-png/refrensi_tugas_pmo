# Panduan Pembagian Tugas & Kolaborasi GitHub — Foresta Adventure

Dokumen ini berisi pembagian tugas untuk **4 anggota kelompok**, panduan setup **database MySQL** di masing-masing laptop, serta tutorial **upload/push file sesuai bagian masing-masing** menggunakan **GitHub**.

> **ATURAN WAJIB:**
> 1. **DILARANG `git push` langsung ke branch `main`!**
> 2. Setiap anggota **wajib** bekerja dan melakukan `push` di **branch fitur masing-masing**, lalu menggabungkannya ke `main` melalui **Pull Request (PR)** di GitHub.
> 3. Saat melakukan `git add`, pastikan **hanya meng-upload file bagian kamu sendiri** (cek dulu dengan `git status`).

---

## 1. Pembagian Tugas Kelompok (4 Anggota)

### Anggota 1 — Database, Backend Auth & Halaman Autentikasi
* **Branch:** `fitur/auth-db`
* **File Tanggung Jawab:**
  * Database MySQL: `database/foresta_adventure.sql`
  * Backend CI4: `foresta_api/app/Config/Database.php`, `foresta_api/app/Config/Routes.php`, `foresta_api/app/Controllers/RestfulController.php`, `RegistrasiController.php`, `LoginController.php`, `foresta_api/app/Models/MMember.php`, `MLogin.php`
  * Flutter Helpers & Auth: `foresta_app/lib/helpers/api.dart`, `api_url.dart`, `app_exception.dart`, `user_info.dart`
  * Flutter Model & BLoC: `foresta_app/lib/model/login.dart`, `registrasi.dart`, `foresta_app/lib/bloc/login_bloc.dart`, `registrasi_bloc.dart`, `logout_bloc.dart`
  * Flutter UI: `foresta_app/lib/ui/splash_page.dart`, `login_page.dart`, `registrasi_page.dart`, `lupa_password_page.dart`

### Anggota 2 — Katalog Produk, Kategori & Fitur Simpan (Wishlist)
* **Branch:** `fitur/katalog-simpan`
* **File Tanggung Jawab:**
  * Backend CI4: `foresta_api/app/Models/MProduk.php`, `MSimpan.php`, `foresta_api/app/Controllers/ProdukController.php`, `SimpanController.php`
  * Flutter Tema & Widget Bersama: `foresta_app/lib/helpers/app_theme.dart`, `foresta_app/lib/widget/product_card.dart`, `category_item.dart`, `promo_banner.dart`, `custom_text_field.dart`, `success_dialog.dart`, `warning_dialog.dart`
  * Flutter Model & BLoC: `foresta_app/lib/model/produk.dart`, `foresta_app/lib/bloc/produk_bloc.dart`, `simpan_bloc.dart`
  * Flutter UI: `foresta_app/lib/ui/main_page.dart`, `beranda_page.dart`, `kategori_page.dart`, `produk_detail_page.dart`, `simpan_page.dart`

### Anggota 3 — Pemesanan, Pembayaran, Pengambilan & Pengembalian
* **Branch:** `fitur/pemesanan-pengembalian`
* **File Tanggung Jawab:**
  * Backend CI4: `foresta_api/app/Models/MPemesanan.php`, `MDetailPemesanan.php`, `MPembayaran.php`, `MPengambilan.php`, `MPengembalian.php`, `foresta_api/app/Controllers/PemesananController.php`, `PengembalianController.php`
  * Flutter Model, BLoC & Helper: `foresta_app/lib/model/pemesanan.dart`, `foresta_app/lib/bloc/pemesanan_bloc.dart`, `foresta_app/lib/helpers/format_helper.dart`, `foresta_app/lib/widget/qr_code_widget.dart`
  * Flutter UI: `foresta_app/lib/ui/syarat_ketentuan_page.dart`, `rincian_pemesanan_page.dart`, `pemesanan_berhasil_page.dart`, `qr_code_page.dart`, `qris_page.dart`, `transfer_page.dart`

### Anggota 4 — Riwayat, Profil, Pengujian API & Build APK / Laporan
* **Branch:** `fitur/riwayat-profil`
* **File Tanggung Jawab:**
  * Backend CI4: `foresta_api/app/Controllers/ProfileController.php`
  * Flutter BLoC & Widget: `foresta_app/lib/bloc/profile_bloc.dart`, `foresta_app/lib/widget/booking_card.dart`
  * Flutter UI: `foresta_app/lib/ui/riwayat_page.dart`, `riwayat_detail_page.dart`, `profil_page.dart`, `informasi_akun_page.dart`, `ubah_password_page.dart`, `bantuan_page.dart`
  * QA, Build & Dokumentasi: Pengujian semua endpoint di Postman, menjalankan `flutter build apk --release`, serta menyusun laporan/slide presentasi.

---

## 2. Panduan Database MySQL (Penting Dibaca Semua Anggota!)

### Bagaimana Cara Kerja Database di Proyek Ini?
* **Yang membuat struktur tabel cukup 1 orang** (Anggota 1) di dalam file `database/foresta_adventure.sql` yang sudah di-upload ke GitHub.
* **GitHub hanya menyimpan file `.sql`, bukan server MySQL yang sedang berjalan.** Jadi setelah `git clone`, database di XAMPP teman-teman masih kosong.
* **Setiap anggota TIDAK perlu membuat tabel dari nol**, cukup **import** file `database/foresta_adventure.sql` ke phpMyAdmin di laptop masing-masing (sekali saja).

### Langkah Import Database di Laptop Masing-Masing:
1. Buka **XAMPP Control Panel**, lalu klik **Start** pada **Apache** dan **MySQL**.
2. Buka browser dan masuk ke `http://localhost/phpmyadmin`.
3. Klik menu **Import** di bagian atas (tidak perlu buat database manual, karena di dalam file `.sql` sudah ada perintah `CREATE DATABASE IF NOT EXISTS foresta_adventure`).
4. Klik **Choose File**, lalu pilih file:
   `c:\xampp\htdocs\projek_pmo\database\foresta_adventure.sql`
5. Scroll ke bawah lalu klik **Import / Go**.
6. Pastikan muncul database **`foresta_adventure`** di panel kiri dengan **10 tabel** (`member`, `member_token`, `kategori`, `produk`, `simpan`, `pemesanan`, `detail_pemesanan`, `pembayaran`, `pengambilan`, `pengembalian`) beserta data awalnya.

### Jika Ada Perubahan Tabel / Kolom Baru:
* Anggota yang mengubah struktur database wajib memperbarui file `database/foresta_adventure.sql`, lalu `commit` & `push` ke branch-nya hingga masuk ke `main`.
* Anggota lain cukup menjalankan `git pull origin main`, lalu **re-import** file `database/foresta_adventure.sql` di phpMyAdmin masing-masing (atau hapus database lama lalu import ulang).

*(Catatan: Jika hanya ingin mengecek tampilan UI Flutter tanpa menyalakan XAMPP, aplikasi sudah dilengkapi `MockData` bawaan agar tetap bisa dibuka.)*

---

## 3. Tutorial Kolaborasi GitHub (Langkah demi Langkah)

### A. Setup Awal Repository (Dilakukan 1x oleh Ketua / Anggota 1)
1. Buat repository baru di GitHub (misal: `foresta-adventure`), **jangan** centang *Add README* atau *.gitignore*.
2. Buka terminal di folder `c:\xampp\htdocs\projek_pmo`, lalu jalankan:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: database, CI4 API, dan Flutter Foresta Adventure"
   git branch -M main
   git remote add origin https://github.com/USERNAME_KETUA/foresta-adventure.git
   git push -u origin main
   ```
3. Undang semua anggota di GitHub:
   * Buka repo di GitHub → **Settings** → **Collaborators** → **Add people** → masukkan username/email 3 anggota lainnya.
   * Anggota yang diundang wajib klik **Accept Invitation** di email/notifikasi GitHub.
4. Aktifkan proteksi branch `main` (agar tidak ada yang tidak sengaja push ke `main`):
   * **Settings** → **Branches** → **Add branch protection rule** → isi `main` → centang **Require a pull request before merging**.

---

### B. Clone & Buat Branch Sendiri (Dilakukan Tiap Anggota)
1. Buka terminal di folder `c:\xampp\htdocs\`:
   ```bash
   git clone https://github.com/USERNAME_KETUA/foresta-adventure.git projek_pmo
   cd projek_pmo
   ```
2. Buat dan pindah ke branch sesuai tugas masing-masing (**jangan bekerja di `main`**):
   * **Anggota 1:** `git checkout -b fitur/auth-db`
   * **Anggota 2:** `git checkout -b fitur/katalog-simpan`
   * **Anggota 3:** `git checkout -b fitur/pemesanan-pengembalian`
   * **Anggota 4:** `git checkout -b fitur/riwayat-profil`
3. Cek posisi branch saat ini:
   ```bash
   git branch
   ```
   *(Pastikan tanda `*` ada di branch fitur kamu, BUKAN di `main`.)*

---

### C. Panduan Upload / Push File Bagian Masing-Masing
Sebelum upload, **selalu cek file apa saja yang berubah** dengan `git status` agar tidak salah meng-upload file milik anggota lain.

#### 1. Cek perubahan & branch:
```bash
git branch
git status
```

#### 2. Pilih file bagian kamu dengan `git add`:
* Jika kamu hanya mengedit file bagianmu sendiri, kamu bisa pakai `git add <nama_file>` agar lebih aman, atau `git add .` jika sudah yakin semua file di `git status` adalah bagianmu.
* **Contoh per anggota:**

  * **Anggota 1 (`fitur/auth-db`):**
    ```bash
    git add database/foresta_adventure.sql foresta_api/app/Config/ foresta_api/app/Controllers/LoginController.php foresta_api/app/Controllers/RegistrasiController.php foresta_app/lib/ui/login_page.dart foresta_app/lib/ui/registrasi_page.dart
    git commit -m "Update auth API, database, dan halaman login/registrasi"
    git push -u origin fitur/auth-db
    ```
  * **Anggota 2 (`fitur/katalog-simpan`):**
    ```bash
    git add foresta_api/app/Controllers/ProdukController.php foresta_api/app/Controllers/SimpanController.php foresta_app/lib/ui/beranda_page.dart foresta_app/lib/ui/kategori_page.dart foresta_app/lib/ui/produk_detail_page.dart foresta_app/lib/ui/simpan_page.dart
    git commit -m "Update katalog produk, kategori, dan halaman simpan"
    git push -u origin fitur/katalog-simpan
    ```
  * **Anggota 3 (`fitur/pemesanan-pengembalian`):**
    ```bash
    git add foresta_api/app/Controllers/PemesananController.php foresta_api/app/Controllers/PengembalianController.php foresta_app/lib/ui/rincian_pemesanan_page.dart foresta_app/lib/ui/pemesanan_berhasil_page.dart foresta_app/lib/ui/qr_code_page.dart
    git commit -m "Update alur pemesanan, pembayaran, dan pengembalian alat"
    git push -u origin fitur/pemesanan-pengembalian
    ```
  * **Anggota 4 (`fitur/riwayat-profil`):**
    ```bash
    git add foresta_api/app/Controllers/ProfileController.php foresta_app/lib/ui/riwayat_page.dart foresta_app/lib/ui/riwayat_detail_page.dart foresta_app/lib/ui/profil_page.dart
    git commit -m "Update riwayat pengembalian, profil, dan bantuan"
    git push -u origin fitur/riwayat-profil
    ```

> **INGAT:** Jangan pernah menulis `git push origin main`! Selalu pakai nama branch kamu sendiri (`fitur/...`).

---

### D. Cara Menggabungkan ke `main` (Pull Request)
1. Buka halaman repository di GitHub.
2. Klik tombol kuning **Compare & pull request** yang muncul setelah kamu push.
3. Pastikan arah merge adalah: **`base: main` ← `compare: fitur/nama-branch-kamu`**.
4. Isi judul & deskripsi singkat perubahanmu, lalu klik **Create pull request**.
5. Setelah dicek bersama tim, klik **Merge pull request** → **Confirm merge**.

---

### E. Cara Mengambil Update Terbaru dari Anggota Lain
Sebelum mulai ngoding di hari berikutnya, tarik update terbaru dari `main` ke branch kamu:
```bash
git pull origin main
```

---

## 4. Setup Lokal Setelah `git clone`
Karena folder `vendor/` dan `.dart_tool/` diabaikan oleh `.gitignore`:
1. **Database:** Import `database/foresta_adventure.sql` ke phpMyAdmin XAMPP lokal.
2. **Flutter:** Masuk ke folder `foresta_app` lalu jalankan `flutter pub get`.
3. **CodeIgniter 4:** Pastikan framework CI4 sudah terpasang di folder `foresta_api` (`composer install` jika menggunakan starter CI4).
