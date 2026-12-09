import 'package:flutter/material.dart';
import '../bloc/profile_bloc.dart';
import '../helpers/app_theme.dart';
import '../helpers/user_info.dart';
import '../widget/custom_text_field.dart';
import '../widget/success_dialog.dart';

class InformasiAkunPage extends StatefulWidget {
  const InformasiAkunPage({Key? key}) : super(key: key);

  @override
  State<InformasiAkunPage> createState() => _InformasiAkunPageState();
}

class _InformasiAkunPageState extends State<InformasiAkunPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _noHpController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    UserInfo().getUserProfile().then((p) {
      if (!mounted) return;
      _namaController.text = p['nama'] ?? '';
      _usernameController.text = p['username'] ?? '';
      _emailController.text = p['email'] ?? '';
      _noHpController.text = p['no_hp'] ?? '';
    });
  }

  @override
  void dispose() {
    _namaController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _noHpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(title: const Text('Informasi Akun')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: AppTheme.primaryGreen.withOpacity(0.12),
                child: const Icon(
                  Icons.person,
                  size: 46,
                  color: AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(height: 22),
              CustomTextField(
                controller: _namaController,
                labelText: 'Nama lengkap',
                hintText: 'Masukkan nama lengkap',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Nama lengkap wajib diisi' : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _usernameController,
                labelText: 'Username',
                hintText: 'Masukkan username',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Username wajib diisi' : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _emailController,
                labelText: 'Email',
                hintText: 'Masukkan email',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Email wajib diisi' : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _noHpController,
                labelText: 'No. HP',
                hintText: 'Masukkan nomor HP',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'No. HP wajib diisi' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _simpan,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: AppTheme.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('Simpan Perubahan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    await ProfileBloc.updateProfile(
      nama: _namaController.text.trim(),
      username: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      noHp: _noHpController.text.trim(),
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    showDialog(
      context: context,
      builder: (_) => SuccessDialog(
        description: 'Perubahan informasi akun berhasil disimpan',
        okClick: () => Navigator.pop(context),
      ),
    );
  }
}
