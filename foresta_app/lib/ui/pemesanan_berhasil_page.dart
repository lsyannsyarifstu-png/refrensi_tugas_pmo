import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/pemesanan.dart';
import 'main_page.dart';
import 'qr_code_page.dart';
import 'qris_page.dart';
import 'transfer_page.dart';

class PemesananBerhasilPage extends StatelessWidget {
  final Pemesanan pemesanan;
  const PemesananBerhasilPage({Key? key, required this.pemesanan})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              const Icon(
                Icons.check_circle,
                color: AppTheme.secondaryGreen,
                size: 86,
              ),
              const SizedBox(height: 16),
              const Text(
                'Pemesanan Berhasil',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pemesananmu sudah terkonfirmasi dan QR-Code siap digunakan',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.textGrey, fontSize: 13),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.backgroundGrey,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    _rowInfo('Kode Booking', pemesanan.kodeBooking),
                    _rowInfo('Jenis Produk', pemesanan.namaProduk),
                    _rowInfo('Periode Sewa',
                        '${pemesanan.tanggalAmbil} - ${pemesanan.tanggalKembali}'),
                    _rowInfo('Metode Pembayaran', pemesanan.metodePembayaran),
                    _rowInfo('Status Pembayaran', pemesanan.statusPembayaran),
                    const Divider(height: 18),
                    _rowInfo(
                      'Total',
                      FormatHelper.formatRupiah(pemesanan.totalHarga),
                      isBold: true,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _openInstruksi(context),
                  child: Text(
                    pemesanan.metodePembayaran == 'QRIS'
                        ? 'Bayar dengan QRIS'
                        : pemesanan.metodePembayaran == 'Transfer'
                            ? 'Lihat Virtual Account'
                            : 'QR-Code',
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainPage(initialIndex: 0),
                      ),
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppTheme.backgroundGrey,
                    foregroundColor: AppTheme.textDark,
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Kembali ke Beranda'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rowInfo(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 12, color: AppTheme.textGrey)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: isBold ? 14 : 12,
                fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                color: isBold ? AppTheme.primaryGreen : AppTheme.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openInstruksi(BuildContext context) {
    Widget page;
    if (pemesanan.metodePembayaran == 'QRIS') {
      page = QrisPage(pemesanan: pemesanan);
    } else if (pemesanan.metodePembayaran == 'Transfer') {
      page = TransferPage(pemesanan: pemesanan);
    } else {
      page = QrCodePage(pemesanan: pemesanan);
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
