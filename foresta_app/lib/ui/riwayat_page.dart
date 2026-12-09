import 'package:flutter/material.dart';
import '../bloc/pemesanan_bloc.dart';
import '../helpers/app_theme.dart';
import '../model/pemesanan.dart';
import '../widget/booking_card.dart';
import '../widget/promo_banner.dart';
import 'kategori_page.dart';
import 'riwayat_detail_page.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({Key? key}) : super(key: key);

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  String _selectedTab = 'Semua';
  final List<String> _tabs = const [
    'Semua',
    'Selesai',
    'Proses',
    'Dibatalkan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Riwayat Pesanan')),
      body: Column(
        children: [
          Container(
            color: AppTheme.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _tabs.map((tab) {
                final active = _selectedTab == tab;
                return ChoiceChip(
                  label: Text(tab),
                  selected: active,
                  selectedColor: AppTheme.primaryGreen,
                  labelStyle: TextStyle(
                    color: active ? AppTheme.white : AppTheme.textDark,
                    fontSize: 12,
                  ),
                  onSelected: (_) => setState(() => _selectedTab = tab),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Pemesanan>>(
              future: PemesananBloc.getPemesanan(status: _selectedTab),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = snapshot.data ?? [];
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length + 1,
                  itemBuilder: (context, index) {
                    if (index == list.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: PromoBanner(
                          title: 'Ingin Sewa Lagi?',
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
                    final item = list[index];
                    return BookingCard(
                      pemesanan: item,
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                RiwayatDetailPage(pemesanan: item),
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
