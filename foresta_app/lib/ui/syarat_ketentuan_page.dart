import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/produk.dart';
import 'rincian_pemesanan_page.dart';

class SyaratKetentuanPage extends StatelessWidget {
  final Produk produk;
  const SyaratKetentuanPage({Key? key, required this.produk}) : super(key: key);

  static const List<String> _poinSyarat = [
    'Penyewa wajib meninggalkan kartu identitas asli (e-KTP / SIM / Paspor) yang masih berlaku sebagai jaminan.',
    'Jam operasional pengambilan dan pengembalian alat adalah pukul 08.00 - 19.00 WIB.',
    'Perhitungan sewa dihitung per hari kalender (maksimal pengembalian pukul 19.00 WIB).',
    'Keterlambatan pengembalian dikenakan denda sebesar Rp20.000/hari per item.',
    'Kerusakan atau kehilangan alat akibat kelalaian penyewa menjadi tanggung jawab penyewa sesuai biaya perbaikan/penggantian.',
    'Pembatalan pesanan maksimal dilakukan H-1 sebelum tanggal pengambilan.',
    'Alat wajib dikembalikan dalam kondisi bersih dan kering (terutama tenda & sleeping bag).',
    'Dengan menekan tombol Pesan, penyewa dianggap telah membaca dan menyetujui seluruh ketentuan Foresta Adventure.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(title: const Text('Syarat dan Ketentuan')),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: _poinSyarat.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: AppTheme.primaryGreen,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: AppTheme.white, fontSize: 12),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _poinSyarat[index],
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textDark,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${FormatHelper.formatRupiah(produk.hargaProduk ?? 0)}/hari',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryGreen,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RincianPemesananPage(produk: produk),
                    ),
                  );
                },
                child: const Text('Pesan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
