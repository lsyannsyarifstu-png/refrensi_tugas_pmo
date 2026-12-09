class Login {
  int? code;
  bool? status;
  String? token;
  int? userID;
  String? nama;
  String? username;
  String? userEmail;
  String? noHp;
  String? message;

  Login({
    this.code,
    this.status,
    this.token,
    this.userID,
    this.nama,
    this.username,
    this.userEmail,
    this.noHp,
    this.message,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    if (obj['code'] == 200 && obj['data'] is Map<String, dynamic>) {
      final data = obj['data'] as Map<String, dynamic>;
      final user = data['user'] as Map<String, dynamic>;
      return Login(
        code: obj['code'],
        status: obj['status'],
        token: data['token']?.toString(),
        userID: int.tryParse(user['id'].toString()),
        nama: user['nama']?.toString(),
        username: user['username']?.toString(),
        userEmail: user['email']?.toString(),
        noHp: user['no_hp']?.toString(),
      );
    }
    return Login(
      code: obj['code'],
      status: obj['status'],
      message: obj['data']?.toString(),
    );
  }
}
