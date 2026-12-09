import 'package:flutter/material.dart';
import '../bloc/pemesanan_bloc.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../helpers/user_info.dart';
import '../model/produk.dart';
import '../widget/product_card.dart';
import '../widget/warning_dialog.dart';
import 'pemesanan_berhasil_page.dart';

class RincianPemesananPage extends StatefulWidget {
  final Produk produk;
  const RincianPemesananPage({Key? key, required this.produk}) : super(key: key);

  @override
  State<RincianPemesananPage> createState() => _RincianPemesananPageState();
}

class _RincianPemesananPageState extends State<RincianPemesananPage> {
  String _nama = 'Ananda Ananta';
  String _noHp = '+62 8172638920';
  int _jumlah = 1;
  DateTime _tanggalAmbil = DateTime.now();
  DateTime _tanggalKembali = DateTime.now().add(const Duration(days: 2));
  String _metodePembayaran = 'Bayar ditempat';
  bool _setuju = false;
  bool _isLoading = false;

  final List<String> _metodeList = const [
    'Bayar ditempat',
    'QRIS',
    'Transfer',
    'E-Wallet',
  ];

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final profile = await UserInfo().getUserProfile();
    if (!mounted) return;
    setState(() {
      _nama = profile['nama'] ?? 'Ananda Ananta';
      _noHp = profile['no_hp'] ?? '+62 8172638920';
    });
  }

  int get _durasiHari {
    final diff = _tanggalKembali.difference(_tanggalAmbil).inDays + 1;
    return diff < 1 ? 1 : diff;
  }

  int get _subtotal => (widget.produk.hargaProduk ?? 0) * _jumlah * _durasiHari;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Rincian Pemesanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCardDataPenyewa(),
            const SizedBox(height: 12),
            _buildCardProduk(),
            const SizedBox(height: 12),
            _buildCardTanggalSewa(),
            const SizedBox(height: 12),
            _buildCardMetodePembayaran(),
            const SizedBox(height: 12),
            _buildCardRincianHarga(),
            const SizedBox(height: 12),
            Row(
              children: [
                Checkbox(
                  value: _setuju,
                  activeColor: AppTheme.primaryGreen,
                  onChanged: (v) => setState(() => _setuju = v ?? false),
                ),
                const Expanded(
                  child: Text(
                    'Saya setuju dengan syarat & ketentuan sewa',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        color: AppTheme.white,
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Pembayaran',
                    style: TextStyle(fontSize: 12, color: AppTheme.textGrey),
                  ),
                  Text(
                    FormatHelper.formatRupiah(_subtotal),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: _isLoading ? null : _submitPesanan,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: AppTheme.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text('Pesan'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardDataPenyewa() {
    return Card(
      color: AppTheme.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Data Penyewa',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const Divider(height: 16),
            Text(_nama, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(_noHp, style: const TextStyle(color: AppTheme.textGrey)),
          ],
        ),
      ),
    );
  }

  Widget _buildCardProduk() {
    return Card(
      color: AppTheme.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                ProductCard.iconForCategory(widget.produk.kategori),
                color: AppTheme.primaryGreen,
                size: 30,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.produk.namaProduk ?? '',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${FormatHelper.formatRupiah(widget.produk.hargaProduk ?? 0)}/hari',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: _jumlah > 1
                      ? () => setState(() => _jumlah--)
                      : null,
                ),
                Text(
                  'x$_jumlah',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => setState(() => _jumlah++),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardTanggalSewa() {
    return Card(
      color: AppTheme.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tanggal Sewa',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  'Total $_durasiHari hari',
                  style: const TextStyle(
                    color: AppTheme.secondaryGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const Divider(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today_outlined,
                  color: AppTheme.primaryGreen),
              title: const Text('Tanggal Ambil', style: TextStyle(fontSize: 12)),
              subtitle: Text(
                FormatHelper.formatTanggal(_tanggalAmbil),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
              onTap: () => _pickDate(isAmbil: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event_available_outlined,
                  color: AppTheme.primaryGreen),
              title:
                  const Text('Tanggal Kembali', style: TextStyle(fontSize: 12)),
              subtitle: Text(
                FormatHelper.formatTanggal(_tanggalKembali),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
              onTap: () => _pickDate(isAmbil: false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardMetodePembayaran() {
    return Card(
      color: AppTheme.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Metode Pembayaran',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const Divider(height: 12),
            ..._metodeList.map(
              (m) => RadioListTile<String>(
                contentPadding: EdgeInsets.zero,
                value: m,
                groupValue: _metodePembayaran,
                activeColor: AppTheme.primaryGreen,
                title: Text(m, style: const TextStyle(fontSize: 14)),
                onChanged: (val) {
                  if (val != null) setState(() => _metodePembayaran = val);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardRincianHarga() {
    return Card(
      color: AppTheme.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Rincian Pembayaran',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const Divider(height: 16),
            _rowHarga('Subtotal ($_durasiHari hari x $_jumlah)',
                FormatHelper.formatRupiah(_subtotal)),
            const SizedBox(height: 6),
            _rowHarga('Diskon', 'Rp. 0'),
            const Divider(height: 16),
            _rowHarga('Total', FormatHelper.formatRupiah(_subtotal), isBold: true),
          ],
        ),
      ),
    );
  }

  Widget _rowHarga(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 15 : 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            fontSize: isBold ? 15 : 13,
            color: isBold ? AppTheme.primaryGreen : AppTheme.textDark,
          ),
        ),
      ],
    );
  }

  Future<void> _pickDate({required bool isAmbil}) async {
    final initial = isAmbil ? _tanggalAmbil : _tanggalKembali;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() {
      if (isAmbil) {
        _tanggalAmbil = picked;
        if (_tanggalKembali.isBefore(_tanggalAmbil)) {
          _tanggalKembali = _tanggalAmbil.add(const Duration(days: 1));
        }
      } else {
        _tanggalKembali = picked.isBefore(_tanggalAmbil)
            ? _tanggalAmbil
            : picked;
      }
    });
  }

  Future<void> _submitPesanan() async {
    if (!_setuju) {
      showDialog(
        context: context,
        builder: (_) => const WarningDialog(
          description: 'Harap setujui syarat & ketentuan sewa terlebih dahulu.',
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    final pesanan = await PemesananBloc.createPemesanan(
      produk: widget.produk,
      jumlah: _jumlah,
      tanggalAmbil: _tanggalAmbil,
      tanggalKembali: _tanggalKembali,
      metodePembayaran: _metodePembayaran,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => PemesananBerhasilPage(pemesanan: pesanan),
      ),
    );
  }
}
