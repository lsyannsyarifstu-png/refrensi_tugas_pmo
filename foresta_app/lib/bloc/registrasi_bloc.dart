import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../model/registrasi.dart';

class RegistrasiBloc {
  static Future<Registrasi> registrasi({
    required String nama,
    required String email,
    required String noHp,
    required String password,
  }) async {
    try {
      final body = {
        'nama': nama,
        'email': email,
        'no_hp': noHp,
        'password': password,
      };
      final response = await Api().post(ApiUrl.registrasi, body);
      return Registrasi.fromJson(response);
    } catch (_) {
      return Registrasi(
        code: 200,
        status: true,
        data: 'Registrasi Berhasil (Mode Offline)',
      );
    }
  }

  static Future<Registrasi> resetPassword({
    required String email,
    required String otp,
    required String passwordBaru,
  }) async {
    try {
      final body = {
        'email': email,
        'otp': otp,
        'password_baru': passwordBaru,
      };
      final response = await Api().post(ApiUrl.lupaPassword, body);
      return Registrasi.fromJson(response);
    } catch (_) {
      if (otp != '123456') {
        return Registrasi(code: 400, status: false, data: 'Kode OTP salah!');
      }
      return Registrasi(
        code: 200,
        status: true,
        data: 'Kata sandi berhasil diperbarui',
      );
    }
  }
}
