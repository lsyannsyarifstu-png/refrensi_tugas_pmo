import 'dart:async';
import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/pemesanan.dart';
import '../widget/qr_code_widget.dart';

class QrisPage extends StatefulWidget {
  final Pemesanan pemesanan;
  const QrisPage({Key? key, required this.pemesanan}) : super(key: key);

  @override
  State<QrisPage> createState() => _QrisPageState();
}

class _QrisPageState extends State<QrisPage> {
  int _secondsLeft = 86399;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft > 0 && mounted) {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _countdown {
    final h = (_secondsLeft ~/ 3600).toString().padLeft(2, '0');
    final m = ((_secondsLeft % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pemesanan;
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(title: const Text('Pembayaran QRIS')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'Batas waktu bayar: $_countdown',
              style: const TextStyle(
                color: AppTheme.errorRed,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            QrCodeWidget(data: 'QRIS-FORESTA-${p.kodeBooking}-${p.totalHarga}', size: 200),
            const SizedBox(height: 16),
            Text(
              'Kode Booking: ${p.kodeBooking}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              'Total: ${FormatHelper.formatRupiah(p.totalHarga)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.backgroundGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Panduan Pembayaran QRIS:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('1. Buka aplikasi e-wallet atau mobile banking.'),
                  Text('2. Pilih menu Scan QR / QRIS.'),
                  Text('3. Arahkan kamera ke kode QR di atas.'),
                  Text('4. Periksa nominal dan konfirmasi pembayaran.'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kode QRIS berhasil disimpan')),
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
