import 'package:flutter/material.dart';
import '../bloc/produk_bloc.dart';
import '../helpers/app_theme.dart';
import '../helpers/user_info.dart';
import '../model/produk.dart';
import '../widget/category_item.dart';
import '../widget/product_card.dart';
import '../widget/promo_banner.dart';
import 'kategori_page.dart';
import 'produk_detail_page.dart';

class BerandaPage extends StatefulWidget {
  final VoidCallback? onGoToRiwayat;
  const BerandaPage({Key? key, this.onGoToRiwayat}) : super(key: key);

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  String _namaUser = 'Ananda';
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final profile = await UserInfo().getUserProfile();
    final full = profile['nama'] ?? 'Ananda';
    if (!mounted) return;
    setState(() {
      _namaUser = full.split(' ').first;
    });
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
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildKategoriSection(context),
                  const SizedBox(height: 18),
                  PromoBanner(
                    title: 'Sewa Alat Outdoor Jadi Lebih Mudah',
                    subtitle: 'Banyak pilihan dan siap ke lapangan',
                    buttonText: 'Cari Sekarang',
                    onPressed: () => _openKategori(context, 'Semua'),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Alat Populer',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                      TextButton(
                        onPressed: () => _openKategori(context, 'Semua'),
                        child: const Text('Lihat Semua'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _buildPopulerGrid(),
                  const SizedBox(height: 20),
                  const Text(
                    'Promo Hari Ini',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  PromoBanner(
                    title: 'PROMO BUNDLING SPESIAL',
                    subtitle:
                        'Hemat dan Siap Mendaki - 1 Tenda + 2 Matras + 1 Sleeping Bag Hanya Rp 95.000/hari!',
                    buttonText: 'Lihat Paket',
                    onPressed: () => _openKategori(context, 'Tenda'),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 14,
        left: 16,
        right: 16,
        bottom: 18,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.primaryGreen,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, $_namaUser',
                    style: const TextStyle(
                      color: AppTheme.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Siap bertualang hari ini?',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Belum ada notifikasi baru'),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: AppTheme.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: (val) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KategoriPage(
                    initialKategori: 'Semua',
                    initialQuery: val.trim(),
                  ),
                ),
              );
            },
            decoration: InputDecoration(
              hintText: 'Apa yang sedang kamu butuhkan?',
              hintStyle: const TextStyle(fontSize: 13, color: AppTheme.textGrey),
              prefixIcon: const Icon(Icons.search, color: AppTheme.primaryGreen),
              filled: true,
              fillColor: AppTheme.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKategoriSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kategori',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: CategoryItem(
                title: 'Tenda',
                icon: Icons.holiday_village_outlined,
                onTap: () => _openKategori(context, 'Tenda'),
              ),
            ),
            Expanded(
              child: CategoryItem(
                title: 'Alat Pendakian',
                icon: Icons.backpack_outlined,
                onTap: () => _openKategori(context, 'Alat Pendakian'),
              ),
            ),
            Expanded(
              child: CategoryItem(
                title: 'Pakaian & Sepatu',
                icon: Icons.checkroom_outlined,
                onTap: () => _openKategori(context, 'Pakaian & Sepatu'),
              ),
            ),
            Expanded(
              child: CategoryItem(
                title: 'Alat Masak',
                icon: Icons.outdoor_grill_outlined,
                onTap: () => _openKategori(context, 'Alat Masak'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPopulerGrid() {
    return FutureBuilder<List<Produk>>(
      future: ProdukBloc.getProduks(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final items = (snapshot.data ?? [])
            .where((p) => p.isPopuler)
            .take(4)
            .toList();
        if (items.isEmpty) {
          return const Text('Belum ada produk populer');
        }
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.78,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final produk = items[index];
            return ProductCard(
              produk: produk,
              isGrid: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProdukDetailPage(produk: produk),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void _openKategori(BuildContext context, String kategori) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => KategoriPage(initialKategori: kategori),
      ),
    );
  }
}
