class Produk {
  int? id;
  String? kodeProduk;
  String? namaProduk;
  String? kategori;
  String? merk;
  String? spesifikasiSingkat;
  String? deskripsi;
  List<String> kelengkapan;
  int? hargaProduk;
  int? stok;
  String? status;
  bool isPopuler;
  String? gambar;

  Produk({
    this.id,
    this.kodeProduk,
    this.namaProduk,
    this.kategori,
    this.merk,
    this.spesifikasiSingkat,
    this.deskripsi,
    this.kelengkapan = const [],
    this.hargaProduk,
    this.stok,
    this.status,
    this.isPopuler = false,
    this.gambar,
  });

  factory Produk.fromJson(Map<String, dynamic> obj) {
    final rawKelengkapan = obj['kelengkapan']?.toString() ?? '';
    final listKelengkapan = rawKelengkapan.isEmpty
        ? <String>[]
        : rawKelengkapan.split('|').map((e) => e.trim()).toList();

    return Produk(
      id: int.tryParse(obj['id'].toString()),
      kodeProduk: obj['kode_produk']?.toString(),
      namaProduk: obj['nama_produk']?.toString(),
      kategori: obj['kategori']?.toString() ?? 'Tenda',
      merk: obj['merk']?.toString() ?? 'Eiger',
      spesifikasiSingkat: obj['spesifikasi_singkat']?.toString() ?? '-',
      deskripsi: obj['deskripsi']?.toString() ?? '-',
      kelengkapan: listKelengkapan,
      hargaProduk: int.tryParse(obj['harga'].toString()) ?? 0,
      stok: int.tryParse(obj['stok']?.toString() ?? '5') ?? 5,
      status: obj['status']?.toString() ?? 'Tersedia',
      isPopuler: obj['is_populer'].toString() == '1' || obj['is_populer'] == true,
      gambar: obj['gambar']?.toString(),
    );
  }
}
