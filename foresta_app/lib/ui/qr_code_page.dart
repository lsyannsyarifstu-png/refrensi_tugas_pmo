import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';
import '../helpers/user_info.dart';
import '../model/pemesanan.dart';
import '../widget/qr_code_widget.dart';

class QrCodePage extends StatefulWidget {
  final Pemesanan pemesanan;
  const QrCodePage({Key? key, required this.pemesanan}) : super(key: key);

  @override
  State<QrCodePage> createState() => _QrCodePageState();
}

class _QrCodePageState extends State<QrCodePage> {
  String _namaPenyewa = 'Ananda Ananta';

  @override
  void initState() {
    super.initState();
    UserInfo().getUserProfile().then((p) {
      if (mounted) setState(() => _namaPenyewa = p['nama'] ?? 'Ananda Ananta');
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pemesanan;
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(title: const Text('QR-Code Pengambilan')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Tunjukkan kode QR ini saat pengambilan alat',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.textGrey),
            ),
            const SizedBox(height: 20),
            QrCodeWidget(data: 'FORESTA-${p.kodeBooking}-${p.memberId}', size: 200),
            const SizedBox(height: 16),
            Text(
              'Kode Booking: ${p.kodeBooking}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.backgroundGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Penyewa: $_namaPenyewa'),
                  const SizedBox(height: 4),
                  Text('Produk: ${p.namaProduk} (x${p.jumlah})'),
                  const SizedBox(height: 4),
                  Text('Tanggal Ambil: ${p.tanggalAmbil}'),
                  const SizedBox(height: 4),
                  Text('Tanggal Kembali: ${p.tanggalKembali}'),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kode QR berhasil disimpan ke galeri')),
                  );
                },
                icon: const Icon(Icons.download_outlined),
                label: const Text('Simpan Kode QR'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
