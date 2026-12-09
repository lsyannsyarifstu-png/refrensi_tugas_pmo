import 'package:flutter/material.dart';
import '../bloc/produk_bloc.dart';
import '../helpers/app_theme.dart';
import '../model/produk.dart';
import '../widget/product_card.dart';
import '../widget/promo_banner.dart';
import 'produk_detail_page.dart';

class KategoriPage extends StatefulWidget {
  final String initialKategori;
  final String initialQuery;

  const KategoriPage({
    Key? key,
    this.initialKategori = 'Semua',
    this.initialQuery = '',
  }) : super(key: key);

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  late String _selectedKategori;
  late TextEditingController _searchController;

  final List<Map<String, String>> _filters = const [
    {'label': 'Semua', 'value': 'Semua'},
    {'label': 'Tenda', 'value': 'Tenda'},
    {'label': 'Pendakian', 'value': 'Alat Pendakian'},
    {'label': 'Pakaian', 'value': 'Pakaian & Sepatu'},
    {'label': 'Masak', 'value': 'Alat Masak'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedKategori = widget.initialKategori;
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(
        title: Text(
          _selectedKategori == 'Semua' ? 'Katalog Produk' : _selectedKategori,
        ),
      ),
      body: Column(
        children: [
          Container(
            color: AppTheme.primaryGreen,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Apa yang sedang kamu butuhkan?',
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
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = _filters[index];
                final bool active = _selectedKategori == item['value'];
                return ChoiceChip(
                  label: Text(item['label']!),
                  selected: active,
                  selectedColor: AppTheme.primaryGreen,
                  labelStyle: TextStyle(
                    color: active ? AppTheme.white : AppTheme.textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    setState(() => _selectedKategori = item['value']!);
                  },
                );
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Produk>>(
              future: ProdukBloc.getProduks(
                kategori: _selectedKategori,
                query: _searchController.text.trim(),
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = snapshot.data ?? [];
                if (list.isEmpty) {
                  return const Center(
                    child: Text('Produk tidak ditemukan'),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length + 1,
                  itemBuilder: (context, index) {
                    if (index == list.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: PromoBanner(
                          title: 'PROMO BUNDLING SPESIAL',
                          subtitle:
                              '1 Tenda + 2 Matras + 1 Sleeping Bag Hanya Rp 95.000/hari!',
                          buttonText: 'Lihat Semua',
                          onPressed: () {
                            setState(() => _selectedKategori = 'Semua');
                          },
                        ),
                      );
                    }
                    final produk = list[index];
                    return ProductCard(
                      produk: produk,
                      isGrid: false,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProdukDetailPage(produk: produk),
                          ),
                        );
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
