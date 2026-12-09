class Pemesanan {
  int? id;
  String kodeBooking;
  int memberId;
  int produkId;
  String namaProduk;
  String kategori;
  int jumlah;
  String tanggalAmbil;
  String tanggalKembali;
  int durasiHari;
  String metodePembayaran;
  int subtotal;
  int diskon;
  int totalHarga;
  String statusPembayaran;
  String statusPesanan;
  String vaNumber;

  // Data Pengambilan & Pengembalian
  String statusPengambilan;
  String jenisJaminan;
  String? noJaminan;
  String? waktuAmbil;
  String? tanggalDikembalikan;
  int hariTerlambat;
  int dendaKeterlambatan;
  String? kondisiKembali;
  int biayaKerusakan;
  int totalDenda;
  String statusDenda;
  String? catatanKembali;

  Pemesanan({
    this.id,
    required this.kodeBooking,
    required this.memberId,
    required this.produkId,
    required this.namaProduk,
    this.kategori = 'Tenda',
    required this.jumlah,
    required this.tanggalAmbil,
    required this.tanggalKembali,
    required this.durasiHari,
    required this.metodePembayaran,
    required this.subtotal,
    this.diskon = 0,
    required this.totalHarga,
    this.statusPembayaran = 'Belum Lunas',
    this.statusPesanan = 'Aktif',
    this.vaNumber = '224008142792890',
    this.statusPengambilan = 'Menunggu',
    this.jenisJaminan = 'e-KTP',
    this.noJaminan,
    this.waktuAmbil,
    this.tanggalDikembalikan,
    this.hariTerlambat = 0,
    this.dendaKeterlambatan = 0,
    this.kondisiKembali,
    this.biayaKerusakan = 0,
    this.totalDenda = 0,
    this.statusDenda = 'Tidak Ada',
    this.catatanKembali,
  });

  factory Pemesanan.fromJson(Map<String, dynamic> obj) {
    return Pemesanan(
      id: int.tryParse(obj['id'].toString()),
      kodeBooking: obj['kode_booking']?.toString() ?? 'TE001',
      memberId: int.tryParse(obj['member_id'].toString()) ?? 1,
      produkId: int.tryParse(obj['produk_id'].toString()) ?? 1,
      namaProduk: obj['nama_produk']?.toString() ?? 'Tenda Eiger Stover 4P',
      kategori: obj['kategori']?.toString() ?? 'Tenda',
      jumlah: int.tryParse(obj['jumlah'].toString()) ?? 1,
      tanggalAmbil: obj['tanggal_ambil']?.toString() ?? '',
      tanggalKembali: obj['tanggal_kembali']?.toString() ?? '',
      durasiHari: int.tryParse(obj['durasi_hari'].toString()) ?? 1,
      metodePembayaran: obj['metode_pembayaran']?.toString() ?? 'Bayar ditempat',
      subtotal: int.tryParse(obj['subtotal'].toString()) ?? 0,
      diskon: int.tryParse(obj['diskon']?.toString() ?? '0') ?? 0,
      totalHarga: int.tryParse(obj['total_harga'].toString()) ?? 0,
      statusPembayaran: obj['status_pembayaran']?.toString() ?? 'Belum Lunas',
      statusPesanan: obj['status_pesanan']?.toString() ?? 'Aktif',
      vaNumber: obj['va_number']?.toString() ?? '224008142792890',
      statusPengambilan: obj['status_pengambilan']?.toString() ?? 'Menunggu',
      jenisJaminan: obj['jenis_jaminan']?.toString() ?? 'e-KTP',
      noJaminan: obj['no_jaminan']?.toString(),
      waktuAmbil: obj['waktu_ambil']?.toString(),
      tanggalDikembalikan: obj['tanggal_dikembalikan']?.toString(),
      hariTerlambat: int.tryParse(obj['hari_terlambat']?.toString() ?? '0') ?? 0,
      dendaKeterlambatan:
          int.tryParse(obj['denda_keterlambatan']?.toString() ?? '0') ?? 0,
      kondisiKembali: obj['kondisi_kembali']?.toString(),
      biayaKerusakan:
          int.tryParse(obj['biaya_kerusakan']?.toString() ?? '0') ?? 0,
      totalDenda: int.tryParse(obj['total_denda']?.toString() ?? '0') ?? 0,
      statusDenda: obj['status_denda']?.toString() ?? 'Tidak Ada',
      catatanKembali: obj['catatan_kembali']?.toString(),
    );
  }
}
