-- =====================================================================
-- DATABASE: foresta_adventure
-- Aplikasi Penyewaan Alat Camping & Outdoor "Foresta Adventure"
-- Alur Lengkap: User/Member -> Katalog -> Simpan -> Pemesanan ->
--               Pembayaran -> Pengambilan -> Pengembalian & Denda
-- =====================================================================

CREATE DATABASE IF NOT EXISTS `foresta_adventure`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `foresta_adventure`;

-- ---------------------------------------------------------------------
-- 1. Tabel `member` (Data pengguna / penyewa & admin toko)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `member` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `nama` VARCHAR(255) NOT NULL,
  `username` VARCHAR(100) NULL,
  `email` VARCHAR(255) NOT NULL,
  `no_hp` VARCHAR(30) NULL,
  `alamat` TEXT NULL,
  `jenis_identitas` ENUM('e-KTP', 'SIM', 'Paspor') DEFAULT 'e-KTP',
  `no_identitas` VARCHAR(50) NULL,
  `foto_profil` VARCHAR(255) NULL,
  `role` ENUM('penyewa', 'admin') NOT NULL DEFAULT 'penyewa',
  `password` VARCHAR(255) NOT NULL,
  `otp_code` VARCHAR(10) NULL,
  `otp_expired_at` DATETIME NULL,
  `is_verified` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_member_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 2. Tabel `member_token` (Token sesi login Bearer/auth_key)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `member_token` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `member_id` INT(11) NOT NULL,
  `auth_key` VARCHAR(255) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_token_member` (`member_id`),
  CONSTRAINT `fk_token_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 3. Tabel `kategori` (Kategori alat outdoor)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `kategori` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `nama_kategori` VARCHAR(100) NOT NULL,
  `deskripsi` VARCHAR(255) NULL,
  `ikon` VARCHAR(100) NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_nama_kategori` (`nama_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 4. Tabel `produk` (Katalog alat camping & outdoor)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `produk` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `kategori_id` INT(11) NULL,
  `kode_produk` VARCHAR(50) NOT NULL,
  `nama_produk` VARCHAR(255) NOT NULL,
  `kategori` ENUM('Tenda', 'Alat Pendakian', 'Pakaian & Sepatu', 'Alat Masak') NOT NULL,
  `merk` VARCHAR(100) NOT NULL DEFAULT 'Eiger',
  `spesifikasi_singkat` VARCHAR(150) NOT NULL,
  `deskripsi` TEXT NOT NULL,
  `kelengkapan` TEXT NOT NULL COMMENT 'Dipisahkan tanda | (pipe)',
  `harga` INT(11) NOT NULL COMMENT 'Harga sewa per hari dalam Rupiah',
  `denda_per_hari` INT(11) NOT NULL DEFAULT 20000 COMMENT 'Denda keterlambatan per hari per item',
  `stok` INT(11) NOT NULL DEFAULT 5,
  `status` ENUM('Tersedia', 'Habis') NOT NULL DEFAULT 'Tersedia',
  `is_populer` TINYINT(1) NOT NULL DEFAULT 0,
  `gambar` VARCHAR(255) NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kode_produk` (`kode_produk`),
  KEY `fk_produk_kategori` (`kategori_id`),
  CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 5. Tabel `simpan` (Wishlist / Bookmark produk per member)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `simpan` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `member_id` INT(11) NOT NULL,
  `produk_id` INT(11) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_simpan_member_produk` (`member_id`, `produk_id`),
  KEY `fk_simpan_member` (`member_id`),
  KEY `fk_simpan_produk` (`produk_id`),
  CONSTRAINT `fk_simpan_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_simpan_produk` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 6. Tabel `pemesanan` (Header transaksi penyewaan alat)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `pemesanan` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_booking` VARCHAR(30) NOT NULL,
  `member_id` INT(11) NOT NULL,
  `produk_id` INT(11) NOT NULL,
  `jumlah` INT(11) NOT NULL DEFAULT 1,
  `tanggal_ambil` DATE NOT NULL,
  `tanggal_kembali` DATE NOT NULL,
  `durasi_hari` INT(11) NOT NULL,
  `metode_pembayaran` ENUM('Bayar ditempat', 'QRIS', 'Transfer', 'E-Wallet') NOT NULL,
  `subtotal` INT(11) NOT NULL,
  `diskon` INT(11) NOT NULL DEFAULT 0,
  `total_harga` INT(11) NOT NULL,
  `status_pembayaran` ENUM('Belum Lunas', 'Lunas', 'Dibatalkan') NOT NULL DEFAULT 'Belum Lunas',
  `status_pesanan` ENUM('Aktif', 'Proses', 'Sedang Disewa', 'Selesai', 'Dibatalkan') NOT NULL DEFAULT 'Aktif',
  `va_number` VARCHAR(50) NULL,
  `catatan` TEXT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_kode_booking` (`kode_booking`),
  KEY `fk_pemesanan_member` (`member_id`),
  KEY `fk_pemesanan_produk` (`produk_id`),
  CONSTRAINT `fk_pemesanan_member` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_pemesanan_produk` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 7. Tabel `detail_pemesanan` (Rincian item per kode booking)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `detail_pemesanan` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `pemesanan_id` INT(11) NOT NULL,
  `produk_id` INT(11) NOT NULL,
  `jumlah` INT(11) NOT NULL DEFAULT 1,
  `harga_satuan` INT(11) NOT NULL,
  `subtotal` INT(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_detail_pemesanan` (`pemesanan_id`),
  KEY `fk_detail_produk` (`produk_id`),
  CONSTRAINT `fk_detail_pemesanan` FOREIGN KEY (`pemesanan_id`) REFERENCES `pemesanan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_detail_produk` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 8. Tabel `pembayaran` (Riwayat & instruksi pembayaran)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `pembayaran` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `pemesanan_id` INT(11) NOT NULL,
  `metode_pembayaran` ENUM('Bayar ditempat', 'QRIS', 'Transfer', 'E-Wallet') NOT NULL,
  `va_number` VARCHAR(50) NULL,
  `kode_qris` VARCHAR(255) NULL,
  `jumlah_bayar` INT(11) NOT NULL,
  `batas_waktu_bayar` DATETIME NULL,
  `waktu_bayar` DATETIME NULL,
  `status_pembayaran` ENUM('Belum Lunas', 'Lunas', 'Kadaluwarsa', 'Dibatalkan') NOT NULL DEFAULT 'Belum Lunas',
  `bukti_bayar` VARCHAR(255) NULL,
  PRIMARY KEY (`id`),
  KEY `fk_pembayaran_pemesanan` (`pemesanan_id`),
  CONSTRAINT `fk_pembayaran_pemesanan` FOREIGN KEY (`pemesanan_id`) REFERENCES `pemesanan` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 9. Tabel `pengambilan` (Proses serah terima alat & jaminan identitas)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `pengambilan` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `pemesanan_id` INT(11) NOT NULL,
  `petugas_id` INT(11) NULL,
  `waktu_ambil` DATETIME NULL,
  `jenis_jaminan` ENUM('e-KTP', 'SIM', 'Paspor') NOT NULL DEFAULT 'e-KTP',
  `no_jaminan` VARCHAR(50) NULL,
  `kondisi_awal` ENUM('Baik', 'Catatan Khusus') NOT NULL DEFAULT 'Baik',
  `catatan_ambil` TEXT NULL,
  `status_pengambilan` ENUM('Menunggu', 'Sudah Diambil') NOT NULL DEFAULT 'Menunggu',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pengambilan_pemesanan` (`pemesanan_id`),
  KEY `fk_pengambilan_petugas` (`petugas_id`),
  CONSTRAINT `fk_pengambilan_pemesanan` FOREIGN KEY (`pemesanan_id`) REFERENCES `pemesanan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_pengambilan_petugas` FOREIGN KEY (`petugas_id`) REFERENCES `member` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- 10. Tabel `pengembalian` (Proses pengembalian alat, cek kondisi, & denda)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `pengembalian` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `pemesanan_id` INT(11) NOT NULL,
  `petugas_id` INT(11) NULL,
  `tanggal_dikembalikan` DATETIME NOT NULL,
  `hari_terlambat` INT(11) NOT NULL DEFAULT 0,
  `denda_keterlambatan` INT(11) NOT NULL DEFAULT 0 COMMENT 'Rp20.000/hari per item',
  `kondisi_kembali` ENUM('Baik', 'Rusak Ringan', 'Rusak Berat', 'Hilang') NOT NULL DEFAULT 'Baik',
  `biaya_kerusakan` INT(11) NOT NULL DEFAULT 0,
  `total_denda` INT(11) NOT NULL DEFAULT 0,
  `status_denda` ENUM('Tidak Ada', 'Belum Dibayar', 'Lunas') NOT NULL DEFAULT 'Tidak Ada',
  `jaminan_dikembalikan` TINYINT(1) NOT NULL DEFAULT 1,
  `catatan_kembali` TEXT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pengembalian_pemesanan` (`pemesanan_id`),
  KEY `fk_pengembalian_petugas` (`petugas_id`),
  CONSTRAINT `fk_pengembalian_pemesanan` FOREIGN KEY (`pemesanan_id`) REFERENCES `pemesanan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_pengembalian_petugas` FOREIGN KEY (`petugas_id`) REFERENCES `member` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- DATA AWAL (SEED DATA) SESUAI DESAIN UI FORESTA ADVENTURE
-- =====================================================================

-- Akun Demo Penyewa & Admin (password: "Foresta123" / bcrypt)
INSERT INTO `member` (`id`, `nama`, `username`, `email`, `no_hp`, `alamat`, `jenis_identitas`, `no_identitas`, `role`, `password`, `is_verified`) VALUES
(1, 'Ananda Ananta', 'ananda', 'ananda@foresta.id', '+62 8172638920', 'Jl. Cikura No. 12, Cilacap', 'e-KTP', '3301012345670001', 'penyewa', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1),
(2, 'Admin Foresta', 'admin', 'admin@forestaadventure.id', '+62 8172638900', 'Jl. Cikura No. 1, Cilacap', 'e-KTP', '3301010000000001', 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1);

-- Kategori Alat
INSERT INTO `kategori` (`id`, `nama_kategori`, `deskripsi`, `ikon`) VALUES
(1, 'Tenda', 'Tenda dome, ultralight, dan tenda keluarga', 'holiday_village_outlined'),
(2, 'Alat Pendakian', 'Carrier, trekking pole, headlamp, dan navigasi', 'backpack_outlined'),
(3, 'Pakaian & Sepatu', 'Jaket gunung, sepatu hiking, sarung tangan, gaiter', 'checkroom_outlined'),
(4, 'Alat Masak', 'Kompor portable, nesting set, sleeping bag & matras', 'outdoor_grill_outlined');

-- Produk Katalog
INSERT INTO `produk` (`id`, `kategori_id`, `kode_produk`, `nama_produk`, `kategori`, `merk`, `spesifikasi_singkat`, `deskripsi`, `kelengkapan`, `harga`, `denda_per_hari`, `stok`, `status`, `is_populer`, `gambar`) VALUES
(1, 1, 'TND-001', 'Tenda Eiger Stover 4P', 'Tenda', 'Eiger', 'Kapasitas 4 orang', 'Tenda camping double layer tahan hujan dan angin kencang. Cocok untuk pendakian gunung maupun camping ceria bersama teman atau keluarga.', 'Flysheet & Inner Tenda|Frame Fiber Lengkap|12 Pasak Aluminium|Tali Guyline|Tas Tenda', 70000, 20000, 6, 'Tersedia', 1, 'tenda_stover_4p.png'),
(2, 1, 'TND-002', 'Tenda Consina Magnum 4P', 'Tenda', 'Consina', 'Kapasitas 4 orang', 'Tenda dome dengan teras depan luas untuk menyimpan carrier dan perlengkapan masak.', 'Flysheet Waterproof|Frame Alloy|10 Pasak|Tas Tenda', 65000, 20000, 4, 'Tersedia', 0, 'tenda_magnum_4p.png'),
(3, 1, 'TND-003', 'Tenda Ultralight Naturehike 2P', 'Tenda', 'Naturehike', 'Kapasitas 2 orang', 'Tenda ultralight ringan hanya 1.8 kg, mudah dipasang dan ringkas di dalam carrier.', 'Tenda Cloud Up 2|Footprint|Frame Alloy|Pasak Y-Shape|Tas Kompresi', 60000, 20000, 5, 'Tersedia', 1, 'tenda_ultralight_2p.png'),
(4, 2, 'PDK-001', 'Carrier Osprey Atmos AG 50L', 'Alat Pendakian', 'Osprey', 'Kapasitas 50L', 'Tas gunung dengan sistem suspensi Anti-Gravity yang sangat nyaman di punggung untuk perjalanan multi-hari.', 'Carrier 50L|Rain Cover Original|Tali Dada & Pinggang', 55000, 20000, 5, 'Tersedia', 1, 'carrier_osprey_50l.png'),
(5, 2, 'PDK-002', 'Trekking Pole Naturehike Carbon', 'Alat Pendakian', 'Naturehike', 'Sepasang (2 pcs)', 'Tongkat pendakian bahan carbon ringan dan kuat, mengurangi beban lutut saat turun gunung.', '2x Trekking Pole|2x Mud Basket|2x Rubber Tip', 25000, 20000, 10, 'Tersedia', 1, 'trekking_pole.png'),
(6, 2, 'PDK-003', 'Headlamp Black Diamond Spot 400', 'Alat Pendakian', 'Black Diamond', '400 Lumens', 'Senter kepala tahan air dengan mode cahaya putih dan merah untuk navigasi malam.', 'Headlamp|Baterai AAA 3 pcs|Strap Elastis', 20000, 20000, 8, 'Tersedia', 0, 'headlamp.png'),
(7, 3, 'PKN-001', 'Jaket Gunung Eiger Windproof', 'Pakaian & Sepatu', 'Eiger', 'Ukuran M-XL', 'Jaket gunung tahan angin dan percikan air dengan lapisan dalam polar hangat.', 'Jaket Windproof|Hoodie Lipat|Pouch Jaket', 35000, 20000, 7, 'Tersedia', 0, 'jaket_eiger.png'),
(8, 3, 'PKN-002', 'Sepatu Gunung Consina Hiking', 'Pakaian & Sepatu', 'Consina', 'Ukuran 39-44', 'Sepatu trekking sol Vibram anti selip dengan perlindungan pergelangan kaki.', 'Sepasang Sepatu Hiking|Insole Nyaman|Tas Sepatu', 45000, 20000, 6, 'Tersedia', 0, 'sepatu_consina.png'),
(9, 3, 'PKN-003', 'Sarung Tangan & Gaiter Set', 'Pakaian & Sepatu', 'Eiger', 'All Size', 'Paket pelindung tangan dari suhu dingin dan pelindung kaki dari lumpur serta kerikil.', 'Sepasang Sarung Tangan Polar|Sepasang Gaiter Waterproof', 20000, 20000, 8, 'Tersedia', 0, 'sarung_tangan_gaiter.png'),
(10, 4, 'MSK-001', 'Kompor Portable Windproof', 'Alat Masak', 'Kovar', 'Lipat Ringkas', 'Kompor camping portable dengan pelindung angin terintegrasi dan pemantik elektrik.', 'Kompor Windproof|Pouch Hitam', 15000, 20000, 12, 'Tersedia', 0, 'kompor_windproof.png'),
(11, 4, 'MSK-002', 'Nesting Cooking Set DS-300', 'Alat Masak', 'Outdoor', 'Untuk 2-3 orang', 'Satu set peralatan masak aluminium anodized ringan: panci, wajan, teko, dan sendok lipat.', '1x Panci|1x Wajan|1x Teko 0.8L|3x Mangkok Plastik|Sendok & Spons|Tas Jaring', 25000, 20000, 9, 'Tersedia', 1, 'nesting_ds300.png'),
(12, 4, 'MSK-003', 'Matras & Sleeping Bag Polar', 'Alat Masak', 'Eiger', 'Suhu nyaman 10C', 'Paket tidur hangat untuk camping dengan sleeping bag bahan polar tebal dan matras spons.', '1x Sleeping Bag Polar|1x Matras Gulung', 30000, 20000, 10, 'Tersedia', 0, 'sleeping_bag.png');

-- Contoh Wishlist / Simpan
INSERT INTO `simpan` (`member_id`, `produk_id`) VALUES
(1, 1),
(1, 4);

-- Contoh Pemesanan 1: Aktif / Menunggu Pengambilan (TE001)
INSERT INTO `pemesanan` (`id`, `kode_booking`, `member_id`, `produk_id`, `jumlah`, `tanggal_ambil`, `tanggal_kembali`, `durasi_hari`, `metode_pembayaran`, `subtotal`, `diskon`, `total_harga`, `status_pembayaran`, `status_pesanan`, `va_number`) VALUES
(1, 'TE001', 1, 1, 1, '2026-10-17', '2026-10-19', 3, 'Bayar ditempat', 210000, 0, 210000, 'Belum Lunas', 'Aktif', '224008142792890');

INSERT INTO `detail_pemesanan` (`pemesanan_id`, `produk_id`, `jumlah`, `harga_satuan`, `subtotal`) VALUES
(1, 1, 1, 70000, 210000);

INSERT INTO `pembayaran` (`pemesanan_id`, `metode_pembayaran`, `va_number`, `jumlah_bayar`, `batas_waktu_bayar`, `status_pembayaran`) VALUES
(1, 'Bayar ditempat', '224008142792890', 210000, '2026-10-17 19:00:00', 'Belum Lunas');

INSERT INTO `pengambilan` (`pemesanan_id`, `jenis_jaminan`, `status_pengambilan`) VALUES
(1, 'e-KTP', 'Menunggu');

-- Contoh Pemesanan 2: Sudah Selesai & Sudah Dikembalikan (TE002)
INSERT INTO `pemesanan` (`id`, `kode_booking`, `member_id`, `produk_id`, `jumlah`, `tanggal_ambil`, `tanggal_kembali`, `durasi_hari`, `metode_pembayaran`, `subtotal`, `diskon`, `total_harga`, `status_pembayaran`, `status_pesanan`, `va_number`) VALUES
(2, 'TE002', 1, 4, 1, '2026-10-01', '2026-10-03', 3, 'QRIS', 165000, 0, 165000, 'Lunas', 'Selesai', '224008142792890');

INSERT INTO `detail_pemesanan` (`pemesanan_id`, `produk_id`, `jumlah`, `harga_satuan`, `subtotal`) VALUES
(2, 4, 1, 55000, 165000);

INSERT INTO `pembayaran` (`pemesanan_id`, `metode_pembayaran`, `kode_qris`, `jumlah_bayar`, `waktu_bayar`, `status_pembayaran`) VALUES
(2, 'QRIS', 'QRIS-FORESTA-TE002-165000', 165000, '2026-10-01 08:30:00', 'Lunas');

INSERT INTO `pengambilan` (`pemesanan_id`, `petugas_id`, `waktu_ambil`, `jenis_jaminan`, `no_jaminan`, `kondisi_awal`, `catatan_ambil`, `status_pengambilan`) VALUES
(2, 2, '2026-10-01 09:00:00', 'e-KTP', '3301012345670001', 'Baik', 'Alat lengkap beserta rain cover', 'Sudah Diambil');

INSERT INTO `pengembalian` (`pemesanan_id`, `petugas_id`, `tanggal_dikembalikan`, `hari_terlambat`, `denda_keterlambatan`, `kondisi_kembali`, `biaya_kerusakan`, `total_denda`, `status_denda`, `jaminan_dikembalikan`, `catatan_kembali`) VALUES
(2, 2, '2026-10-03 17:30:00', 0, 0, 'Baik', 0, 0, 'Tidak Ada', 1, 'Alat kembali bersih dan lengkap. e-KTP sudah dikembalikan.');
