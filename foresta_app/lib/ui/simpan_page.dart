import 'package:flutter/material.dart';
import '../bloc/simpan_bloc.dart';
import '../helpers/app_theme.dart';
import '../model/produk.dart';
import '../widget/product_card.dart';
import '../widget/promo_banner.dart';
import 'kategori_page.dart';
import 'produk_detail_page.dart';

class SimpanPage extends StatefulWidget {
  const SimpanPage({Key? key}) : super(key: key);

  @override
  State<SimpanPage> createState() => _SimpanPageState();
}

class _SimpanPageState extends State<SimpanPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Simpan')),
      body: Column(
        children: [
          Container(
            color: AppTheme.primaryGreen,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Cari alat tersimpan...',
                hintStyle: const TextStyle(fontSize: 13, color: AppTheme.textGrey),
                prefixIcon:
                    const Icon(Icons.search, color: AppTheme.primaryGreen),
                filled: true,
                fillColor: AppTheme.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Produk>>(
              future: SimpanBloc.getSavedProduks(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final query = _searchController.text.trim().toLowerCase();
                final list = (snapshot.data ?? []).where((p) {
                  if (query.isEmpty) return true;
                  return (p.namaProduk ?? '').toLowerCase().contains(query);
                }).toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length + 1,
                  itemBuilder: (context, index) {
                    if (index == list.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: PromoBanner(
                          title: 'Lengkapi Peralatanmu',
                          subtitle:
                              'Cari alat lagi disini, biar campingmu makin seru!',
                          buttonText: 'Cari Sekarang',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const KategoriPage(),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    final produk = list[index];
                    return ProductCard(
                      produk: produk,
                      isGrid: false,
                      trailingAction: IconButton(
                        icon: const Icon(Icons.bookmark,
                            color: AppTheme.primaryGreen),
                        onPressed: () async {
                          await SimpanBloc.toggleSimpan(produk.id ?? 0);
                          setState(() {});
                        },
                      ),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProdukDetailPage(produk: produk),
                          ),
                        );
                        setState(() {});
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
