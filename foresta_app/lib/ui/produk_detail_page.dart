import 'package:flutter/material.dart';
import '../bloc/simpan_bloc.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/produk.dart';
import '../widget/product_card.dart';
import 'rincian_pemesanan_page.dart';
import 'syarat_ketentuan_page.dart';

class ProdukDetailPage extends StatefulWidget {
  final Produk produk;
  const ProdukDetailPage({Key? key, required this.produk}) : super(key: key);

  @override
  State<ProdukDetailPage> createState() => _ProdukDetailPageState();
}

class _ProdukDetailPageState extends State<ProdukDetailPage> {
  late bool _isSaved;

  @override
  void initState() {
    super.initState();
    _isSaved = SimpanBloc.isSavedSync(widget.produk.id ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.produk;
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: const Text('Detail Produk'),
        actions: [
          IconButton(
            icon: Icon(_isSaved ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () async {
              final saved = await SimpanBloc.toggleSimpan(p.id ?? 0);
              if (!mounted) return;
              setState(() => _isSaved = saved);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(saved
                      ? 'Ditambahkan ke daftar Simpan'
                      : 'Dihapus dari daftar Simpan'),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 220,
              color: AppTheme.primaryGreen.withOpacity(0.08),
              child: Icon(
                ProductCard.iconForCategory(p.kategori),
                size: 110,
                color: AppTheme.primaryGreen,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          p.namaProduk ?? '',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accentGreen.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          p.status ?? 'Tersedia',
                          style: const TextStyle(
                            color: AppTheme.secondaryGreen,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${FormatHelper.formatRupiah(p.hargaProduk ?? 0)}/hari',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        label: Text(p.spesifikasiSingkat ?? '-'),
                        backgroundColor: AppTheme.backgroundGrey,
                      ),
                      Chip(
                        label: Text('Merk ${p.merk ?? '-'}'),
                        backgroundColor: AppTheme.backgroundGrey,
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    p.deskripsi ?? '-',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textGrey,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Kelengkapan Barang',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...p.kelengkapan.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: AppTheme.secondaryGreen,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(item, style: const TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SyaratKetentuanPage(produk: p),
                        ),
                      );
                    },
                    icon: const Icon(Icons.description_outlined),
                    label: const Text('Lihat Syarat dan Ketentuan Sewa'),
                  ),
                ],
              ),
            ),
          ],
        ),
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
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Harga Sewa',
                    style: TextStyle(fontSize: 12, color: AppTheme.textGrey),
                  ),
                  Text(
                    '${FormatHelper.formatRupiah(p.hargaProduk ?? 0)}/hari',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RincianPemesananPage(produk: p),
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
