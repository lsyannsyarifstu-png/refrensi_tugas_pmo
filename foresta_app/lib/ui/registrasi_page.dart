import 'dart:async';
import 'package:flutter/material.dart';
import '../bloc/registrasi_bloc.dart';
import '../helpers/app_theme.dart';
import '../widget/custom_text_field.dart';
import '../widget/success_dialog.dart';
import '../widget/warning_dialog.dart';

class RegistrasiPage extends StatefulWidget {
  const RegistrasiPage({Key? key}) : super(key: key);

  @override
  State<RegistrasiPage> createState() => _RegistrasiPageState();
}

class _RegistrasiPageState extends State<RegistrasiPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _konfirmasiController = TextEditingController();
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());

  bool _isLoading = false;
  bool _setuju = false;
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  String? _otpError;
  int _secondsLeft = 900;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = 900;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        t.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _konfirmasiController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int menit = _secondsLeft ~/ 60;
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: const Text('Daftar Akun'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: _namaController,
                labelText: 'Nama lengkap',
                hintText: 'Masukkan nama lengkap',
                prefixIcon: Icons.person_outline,
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Nama lengkap harus diisi' : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _emailController,
                labelText: 'Email / No. HP',
                hintText: 'Contoh: ananda@foresta.id',
                prefixIcon: Icons.email_outlined,
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Email / No. HP harus diisi' : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _passwordController,
                labelText: 'Kata sandi',
                hintText: 'Minimal 6 karakter',
                prefixIcon: Icons.lock_outline,
                obscureText: _obscurePass,
                suffixIcon: IconButton(
                  icon: Icon(_obscurePass
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined),
                  onPressed: () => setState(() => _obscurePass = !_obscurePass),
                ),
                validator: (v) => (v == null || v.length < 6)
                    ? 'Kata sandi minimal 6 karakter'
                    : null,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                controller: _konfirmasiController,
                labelText: 'Ulangi kata sandi',
                hintText: 'Ulangi kata sandi',
                prefixIcon: Icons.lock_outline,
                obscureText: _obscureConfirm,
                suffixIcon: IconButton(
                  icon: Icon(_obscureConfirm
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined),
                  onPressed: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                ),
                validator: (v) => v != _passwordController.text
                    ? 'Konfirmasi kata sandi tidak sama'
                    : null,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: _setuju,
                    activeColor: AppTheme.primaryGreen,
                    onChanged: (val) => setState(() => _setuju = val ?? false),
                  ),
                  const Expanded(
                    child: Text(
                      'Saya setuju dengan syarat & ketentuan sewa',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              const Text(
                'Verifikasi OTP (Gunakan: 123456)',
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
                      onChanged: (val) {
                        if (val.isNotEmpty && i < 5) {
                          FocusScope.of(context).nextFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              if (_otpError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _otpError!,
                  style: const TextStyle(color: AppTheme.errorRed, fontSize: 12),
                ),
              ],
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Kode akan kadaluwarsa dalam $menit menit',
                    style: const TextStyle(fontSize: 11, color: AppTheme.textGrey),
                  ),
                  GestureDetector(
                    onTap: () {
                      _startTimer();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Kode OTP baru dikirim: 123456')),
                      );
                    },
                    child: const Text(
                      'Kirim ulang kode!',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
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
                      : const Text('Daftar Akun'),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Sudah punya akun? '),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Masuk',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_setuju) {
      showDialog(
        context: context,
        builder: (_) => const WarningDialog(
          description: 'Harap setujui syarat & ketentuan sewa terlebih dahulu.',
        ),
      );
      return;
    }

    final otp = _otpControllers.map((e) => e.text).join();
    if (otp.isNotEmpty && otp != '123456') {
      setState(() => _otpError = 'Kode OTP salah!');
      return;
    }

    setState(() {
      _isLoading = true;
      _otpError = null;
    });

    final res = await RegistrasiBloc.registrasi(
      nama: _namaController.text.trim(),
      email: _emailController.text.trim(),
      noHp: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (res.code == 200) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => SuccessDialog(
          description: 'Registrasi berhasil, silahkan masuk ke akun Anda',
          okClick: () => Navigator.pop(context),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (_) => WarningDialog(
          description: res.data ?? 'Registrasi gagal, silahkan coba lagi',
        ),
      );
    }
  }
}
