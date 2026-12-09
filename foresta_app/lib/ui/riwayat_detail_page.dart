import 'package:flutter/material.dart';
import '../bloc/pemesanan_bloc.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/pemesanan.dart';
import 'qr_code_page.dart';

class RiwayatDetailPage extends StatefulWidget {
  final Pemesanan pemesanan;
  const RiwayatDetailPage({Key? key, required this.pemesanan})
      : super(key: key);

  @override
  State<RiwayatDetailPage> createState() => _RiwayatDetailPageState();
}

class _RiwayatDetailPageState extends State<RiwayatDetailPage> {
  late Pemesanan _pesanan;

  @override
  void initState() {
    super.initState();
    _pesanan = widget.pemesanan;
  }

  @override
  Widget build(BuildContext context) {
    final bool bisaAmbil = _pesanan.statusPesanan == 'Aktif' &&
        _pesanan.statusPengambilan == 'Menunggu';
    final bool bisaKembali = _pesanan.statusPesanan == 'Sedang Disewa' ||
        (_pesanan.statusPesanan == 'Aktif' &&
            _pesanan.statusPengambilan == 'Sudah Diambil');
    final bool bisaBatal = _pesanan.statusPesanan != 'Dibatalkan' &&
        _pesanan.statusPesanan != 'Selesai' &&
        _pesanan.statusPengambilan == 'Menunggu';

    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Detail Pemesanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _row('Kode Booking', _pesanan.kodeBooking),
                    _row('Status Pesanan', _pesanan.statusPesanan),
                    _row('Status Pembayaran', _pesanan.statusPembayaran),
                    const Divider(height: 20),
                    _row('Produk', _pesanan.namaProduk),
                    _row('Jumlah', 'x${_pesanan.jumlah}'),
                    _row('Tanggal Ambil', _pesanan.tanggalAmbil),
                    _row('Tanggal Kembali', _pesanan.tanggalKembali),
                    _row('Durasi', '${_pesanan.durasiHari} hari'),
                    _row('Metode Pembayaran', _pesanan.metodePembayaran),
                    const Divider(height: 20),
                    _row('Total Harga',
                        FormatHelper.formatRupiah(_pesanan.totalHarga),
                        isBold: true),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Status Pengambilan & Pengembalian',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const Divider(height: 18),
                    _row('Status Pengambilan', _pesanan.statusPengambilan),
                    _row('Jaminan Identitas', _pesanan.jenisJaminan),
                    if (_pesanan.waktuAmbil != null)
                      _row('Waktu Ambil', _pesanan.waktuAmbil!),
                    if (_pesanan.tanggalDikembalikan != null) ...[
                      const Divider(height: 18),
                      _row('Dikembalikan Pada', _pesanan.tanggalDikembalikan!),
                      _row('Kondisi Alat', _pesanan.kondisiKembali ?? 'Baik'),
                      _row('Keterlambatan', '${_pesanan.hariTerlambat} hari'),
                      _row('Total Denda',
                          FormatHelper.formatRupiah(_pesanan.totalDenda)),
                      _row('Status Denda', _pesanan.statusDenda),
                      if (_pesanan.catatanKembali != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            'Catatan: ${_pesanan.catatanKembali}',
                            style: const TextStyle(
                                fontSize: 12, color: AppTheme.textGrey),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QrCodePage(pemesanan: _pesanan),
                    ),
                  );
                },
                child: const Text('Tampilkan Kode QR'),
              ),
            ),
            if (bisaAmbil) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondaryGreen,
                  ),
                  onPressed: _prosesAmbilAlat,
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('Konfirmasi Pengambilan Alat'),
                ),
              ),
            ],
            if (bisaKembali) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                  ),
                  onPressed: _prosesKembalikanAlat,
                  icon: const Icon(Icons.assignment_return_outlined),
                  label: const Text('Proses Pengembalian Alat'),
                ),
              ),
            ],
            if (bisaBatal) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.errorRed,
                    side: const BorderSide(color: AppTheme.errorRed),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _confirmBatalkan,
                  child: const Text('Batalkan Pesanan'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.textGrey)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                color: isBold ? AppTheme.primaryGreen : AppTheme.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _prosesAmbilAlat() async {
    await PemesananBloc.ambilAlat(_pesanan.id ?? 1);
    if (!mounted) return;
    setState(() {
      _pesanan.statusPengambilan = 'Sudah Diambil';
      _pesanan.statusPesanan = 'Sedang Disewa';
      _pesanan.statusPembayaran = 'Lunas';
      _pesanan.waktuAmbil = DateTime.now().toString().substring(0, 19);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Alat berhasil diambil. Selamat bertualang!')),
    );
  }

  Future<void> _prosesKembalikanAlat() async {
    await PemesananBloc.kembalikanAlat(_pesanan.id ?? 1);
    if (!mounted) return;
    setState(() {
      _pesanan.statusPesanan = 'Selesai';
      _pesanan.statusPembayaran = 'Lunas';
      _pesanan.tanggalDikembalikan = DateTime.now().toString().substring(0, 19);
      _pesanan.kondisiKembali = 'Baik';
      _pesanan.catatanKembali = 'Alat dikembalikan lengkap dan jaminan diserahkan.';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengembalian alat selesai dicatat.')),
    );
  }

  void _confirmBatalkan() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Batalkan Pesanan'),
        content: const Text('Anda yakin ingin membatalkan pesanan?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorRed),
            onPressed: () async {
              Navigator.pop(ctx);
              await PemesananBloc.batalkanPemesanan(_pesanan.id ?? 1);
              if (!mounted) return;
              setState(() => _pesanan.statusPesanan = 'Dibatalkan');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pesanan berhasil dibatalkan')),
              );
            },
            child: const Text('Ya'),
          ),
        ],
      ),
    );
  }
}
