import 'package:flutter/material.dart';
import '../bloc/logout_bloc.dart';
import '../bloc/pemesanan_bloc.dart';
import '../helpers/app_theme.dart';
import '../helpers/user_info.dart';
import '../model/pemesanan.dart';
import '../widget/booking_card.dart';
import 'bantuan_page.dart';
import 'informasi_akun_page.dart';
import 'login_page.dart';
import 'riwayat_detail_page.dart';
import 'ubah_password_page.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({Key? key}) : super(key: key);

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  String _nama = 'Ananda Ananta';
  String _email = 'ananda@foresta.id';
  String _noHp = '+62 8172638920';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final p = await UserInfo().getUserProfile();
    if (!mounted) return;
    setState(() {
      _nama = p['nama'] ?? 'Ananda Ananta';
      _email = p['email'] ?? 'ananda@foresta.id';
      _noHp = p['no_hp'] ?? '+62 8172638920';
    });
  }

  @override
  Widget build(BuildContext context) {
    final String initial =
        _nama.isNotEmpty ? _nama[0].toUpperCase() : 'A';

    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppTheme.primaryGreen,
                      child: Text(
                        initial,
                        style: const TextStyle(
                          color: AppTheme.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _nama,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(_email,
                              style: const TextStyle(
                                  fontSize: 12, color: AppTheme.textGrey)),
                          Text(_noHp,
                              style: const TextStyle(
                                  fontSize: 12, color: AppTheme.textGrey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Pengaturan Akun',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            Card(
              color: AppTheme.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person_outline,
                        color: AppTheme.primaryGreen),
                    title: const Text('Informasi Akun'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InformasiAkunPage(),
                        ),
                      );
                      _loadProfile();
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.lock_outline,
                        color: AppTheme.primaryGreen),
                    title: const Text('Ubah Kata Sandi'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UbahPasswordPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.help_outline,
                        color: AppTheme.primaryGreen),
                    title: const Text('Bantuan'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BantuanPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.logout, color: AppTheme.errorRed),
                    title: const Text(
                      'Keluar',
                      style: TextStyle(color: AppTheme.errorRed),
                    ),
                    onTap: _confirmLogout,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Riwayat Pemesanan Terakhir',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            FutureBuilder<List<Pemesanan>>(
              future: PemesananBloc.getPemesanan(),
              builder: (context, snapshot) {
                final list = snapshot.data ?? [];
                if (list.isEmpty) {
                  return const Text('Belum ada riwayat pemesanan');
                }
                final last = list.first;
                return BookingCard(
                  pemesanan: last,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            RiwayatDetailPage(pemesanan: last),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Anda akan keluar dari akun Foresta Adventure'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.errorRed),
            onPressed: () async {
              Navigator.pop(ctx);
              await LogoutBloc.logout();
              if (!mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
            child: const Text('Keluar akun'),
          ),
        ],
      ),
    );
  }
}
