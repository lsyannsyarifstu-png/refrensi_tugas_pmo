import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';

class BantuanPage extends StatelessWidget {
  const BantuanPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Bantuan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pertanyaan Umum (FAQ)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: const Column(
                children: [
                  ExpansionTile(
                    title: Text('Bagaimana cara menyewa alat?'),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: Text(
                          'Pilih alat yang dibutuhkan pada halaman Beranda atau Kategori, tekan tombol Pesan, tentukan tanggal ambil dan kembali, lalu pilih metode pembayaran.',
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text('Berapa denda keterlambatan pengembalian?'),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: Text(
                          'Keterlambatan pengembalian alat dikenakan denda sebesar Rp20.000/hari per item.',
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text('Apakah bisa membatalkan pesanan?'),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: Text(
                          'Pesanan dapat dibatalkan melalui menu Riwayat > Detail Pemesanan > Batalkan Pesanan maksimal H-1 pengambilan.',
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text('Apa saja metode pembayaran yang tersedia?'),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: Text(
                          'Tersedia metode Bayar ditempat (COD di toko), QRIS, Transfer Virtual Account, dan E-Wallet.',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Kontak Admin & Toko',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.phone_outlined,
                          color: AppTheme.primaryGreen),
                      title: Text('WhatsApp Admin'),
                      subtitle: Text('+62 817-2638-920'),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.email_outlined,
                          color: AppTheme.primaryGreen),
                      title: Text('Email'),
                      subtitle: Text('admin@forestaadventure.id'),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.location_on_outlined,
                          color: AppTheme.primaryGreen),
                      title: Text('Alamat Toko'),
                      subtitle: Text('Jl. Cikura (Buka 08.00 - 19.00 WIB)'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
