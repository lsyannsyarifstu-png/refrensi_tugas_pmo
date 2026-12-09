import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../helpers/mock_data.dart';
import '../helpers/user_info.dart';

class ProfileBloc {
  static Future<bool> updateProfile({
    required String nama,
    required String username,
    required String email,
    required String noHp,
  }) async {
    final int memberId = await UserInfo().getUserID() ?? 1;
    try {
      await Api().post(ApiUrl.updateProfile(memberId), {
        'nama': nama,
        'username': username,
        'email': email,
        'no_hp': noHp,
      });
    } catch (_) {
      MockData.userName = nama;
      MockData.userUsername = username;
      MockData.userEmail = email;
      MockData.userNoHp = noHp;
    }

    await UserInfo().setUserProfile(
      nama: nama,
      username: username,
      email: email,
      noHp: noHp,
    );
    return true;
  }

  static Future<bool> ubahPassword({
    required String passwordLama,
    required String passwordBaru,
  }) async {
    final int memberId = await UserInfo().getUserID() ?? 1;
    try {
      final response = await Api().post(ApiUrl.ubahPassword(memberId), {
        'password_lama': passwordLama,
        'password_baru': passwordBaru,
      });
      return response['status'] == true;
    } catch (_) {
      return passwordLama.isNotEmpty && passwordBaru.length >= 8;
    }
  }
}
