import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/pemesanan.dart';

class TransferPage extends StatefulWidget {
  final Pemesanan pemesanan;
  const TransferPage({Key? key, required this.pemesanan}) : super(key: key);

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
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
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Transfer Virtual Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Batas waktu bayar: $_countdown',
                      style: const TextStyle(
                        color: AppTheme.errorRed,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Nomor Virtual Account',
                        style: TextStyle(color: AppTheme.textGrey)),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          p.vaNumber,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy, size: 20),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: p.vaNumber));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Nomor VA disalin')),
                            );
                          },
                        ),
                      ],
                    ),
                    const Divider(height: 20),
                    Text(
                      'Total: ${FormatHelper.formatRupiah(p.totalHarga)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: const Column(
                children: [
                  ExpansionTile(
                    title: Text('Petunjuk Pembayaran lewat Mobile Banking'),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Text(
                          '1. Login ke aplikasi Mobile Banking.\n'
                          '2. Pilih menu Transfer > Virtual Account.\n'
                          '3. Masukkan nomor VA di atas dan konfirmasi nominal.\n'
                          '4. Masukkan PIN untuk menyelesaikan pembayaran.',
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text('Petunjuk Pembayaran lewat ATM'),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Text(
                          '1. Masukkan kartu ATM dan PIN Anda.\n'
                          '2. Pilih Transaksi Lainnya > Pembayaran > Virtual Account.\n'
                          '3. Masukkan nomor VA dan tekan Benar.',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
