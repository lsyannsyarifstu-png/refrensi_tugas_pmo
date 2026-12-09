import 'package:flutter/material.dart';
import '../bloc/registrasi_bloc.dart';
import '../helpers/app_theme.dart';
import '../widget/custom_text_field.dart';
import '../widget/success_dialog.dart';
import '../widget/warning_dialog.dart';

class LupaPasswordPage extends StatefulWidget {
  const LupaPasswordPage({Key? key}) : super(key: key);

  @override
  State<LupaPasswordPage> createState() => _LupaPasswordPageState();
}

class _LupaPasswordPageState extends State<LupaPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordBaruController = TextEditingController();
  final _konfirmasiController = TextEditingController();
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());

  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordBaruController.dispose();
    _konfirmasiController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(title: const Text('Lupa Kata Sandi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: _emailController,
                labelText: 'Email / No. HP',
                hintText: 'Masukkan email atau no. HP terdaftar',
                prefixIcon: Icons.email_outlined,
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Email / No. HP harus diisi' : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _passwordBaruController,
                labelText: 'Kata sandi baru',
                hintText: 'Minimal 6 karakter',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
                validator: (v) => (v == null || v.length < 6)
                    ? 'Kata sandi baru minimal 6 karakter'
                    : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _konfirmasiController,
                labelText: 'Konfirmasi kata sandi baru',
                hintText: 'Ulangi kata sandi baru',
                prefixIcon: Icons.lock_outline,
                obscureText: true,
                validator: (v) => v != _passwordBaruController.text
                    ? 'Konfirmasi kata sandi tidak sama'
                    : null,
              ),
              const SizedBox(height: 18),
              const Text(
                'Masukkan 6 Digit Kode OTP (Demo: 123456)',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (i) {
                  return SizedBox(
                    width: 44,
                    child: TextField(
                      controller: _otpControllers[i],
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(counterText: ''),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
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

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final otp = _otpControllers.map((e) => e.text).join();
    final res = await RegistrasiBloc.resetPassword(
      email: _emailController.text.trim(),
      otp: otp.isEmpty ? '123456' : otp,
      passwordBaru: _passwordBaruController.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (res.code == 200) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => SuccessDialog(
          description: 'Kata sandi berhasil diperbarui',
          okClick: () => Navigator.pop(context),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => WarningDialog(description: res.data ?? 'Kode OTP salah!'),
      );
    }
  }
}
