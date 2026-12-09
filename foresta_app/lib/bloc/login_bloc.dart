import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../helpers/mock_data.dart';
import '../model/login.dart';

class LoginBloc {
  static Future<Login> login({
    required String email,
    required String password,
  }) async {
    try {
      final body = {'email': email, 'password': password};
      final response = await Api().post(ApiUrl.login, body);
      return Login.fromJson(response);
    } catch (_) {
      final validUser = email == 'ananda@foresta.id' || email == 'ananda';
      if (validUser && password == 'Foresta123') {
        return Login(
          code: 200,
          status: true,
          token: 'offline-demo-token-foresta',
          userID: 1,
          nama: MockData.userName,
          username: MockData.userUsername,
          userEmail: MockData.userEmail,
          noHp: MockData.userNoHp,
        );
      }
      return Login(
        code: 400,
        status: false,
        message: 'Nama pengguna atau kata sandi salah! Silahkan coba lagi',
      );
    }
  }
}
