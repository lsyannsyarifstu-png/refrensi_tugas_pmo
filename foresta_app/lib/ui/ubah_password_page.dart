import 'package:flutter/material.dart';
import '../bloc/profile_bloc.dart';
import '../helpers/app_theme.dart';
import '../widget/custom_text_field.dart';
import '../widget/success_dialog.dart';
import '../widget/warning_dialog.dart';

class UbahPasswordPage extends StatefulWidget {
  const UbahPasswordPage({Key? key}) : super(key: key);

  @override
  State<UbahPasswordPage> createState() => _UbahPasswordPageState();
}

class _UbahPasswordPageState extends State<UbahPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _lamaController = TextEditingController();
  final _baruController = TextEditingController();
  final _konfirmasiController = TextEditingController();

  bool _min8 = false;
  bool _hasUpper = false;
  bool _hasDigit = false;
  bool _isLoading = false;

  void _validateRealtime(String val) {
    setState(() {
      _min8 = val.length >= 8;
      _hasUpper = val.contains(RegExp(r'[A-Z]'));
      _hasDigit = val.contains(RegExp(r'[0-9]'));
    });
  }

  @override
  void dispose() {
    _lamaController.dispose();
    _baruController.dispose();
    _konfirmasiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(title: const Text('Ubah Kata Sandi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: _lamaController,
                labelText: 'Kata sandi lama',
                hintText: 'Masukkan kata sandi lama',
                obscureText: true,
                validator: (v) => (v == null || v.isEmpty)
                    ? 'Kata sandi lama wajib diisi'
                    : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _baruController,
                labelText: 'Kata sandi baru',
                hintText: 'Masukkan kata sandi baru',
                obscureText: true,
                onChanged: _validateRealtime,
                validator: (v) => (!_min8 || !_hasUpper || !_hasDigit)
                    ? 'Kata sandi baru belum memenuhi syarat'
                    : null,
              ),
              const SizedBox(height: 10),
              _checkItem('Minimal 8 karakter', _min8),
              _checkItem('Mengandung huruf besar', _hasUpper),
              _checkItem('Mengandung angka', _hasDigit),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _konfirmasiController,
                labelText: 'Konfirmasi kata sandi baru',
                hintText: 'Ulangi kata sandi baru',
                obscureText: true,
                validator: (v) => v != _baruController.text
                    ? 'Konfirmasi kata sandi tidak sama'
                    : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: AppTheme.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('Simpan Kata Sandi'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _checkItem(String label, bool valid) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(
            valid ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 16,
            color: valid ? AppTheme.secondaryGreen : AppTheme.textGrey,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: valid ? AppTheme.secondaryGreen : AppTheme.textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final ok = await ProfileBloc.ubahPassword(
      passwordLama: _lamaController.text,
      passwordBaru: _baruController.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (ok) {
      showDialog(
        context: context,
        builder: (_) => SuccessDialog(
          description: 'Kata sandi berhasil diubah',
          okClick: () => Navigator.pop(context),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => const WarningDialog(
          description: 'Kata sandi lama tidak sesuai',
        ),
      );
    }
  }
}
