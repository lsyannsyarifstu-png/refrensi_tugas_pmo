import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  Future<void> setToken(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString('token', value);
  }

  Future<String?> getToken() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('token');
  }

  Future<void> setUserID(int value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setInt('userID', value);
  }

  Future<int?> getUserID() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('userID');
  }

  Future<void> setUserProfile({
    required String nama,
    required String username,
    required String email,
    required String noHp,
  }) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString('nama', nama);
    await pref.setString('username', username);
    await pref.setString('email', email);
    await pref.setString('no_hp', noHp);
  }

  Future<Map<String, String>> getUserProfile() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return {
      'nama': pref.getString('nama') ?? 'Ananda Ananta',
      'username': pref.getString('username') ?? 'ananda',
      'email': pref.getString('email') ?? 'ananda@foresta.id',
      'no_hp': pref.getString('no_hp') ?? '+62 8172638920',
    };
  }

  Future<void> logout() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.clear();
  }
}
