class ApiUrl {
  // Gunakan 10.0.2.2 untuk Android Emulator agar terhubung ke localhost XAMPP
  static const String baseUrl = 'http://10.0.2.2/projek_pmo/foresta_api/public';

  static const String registrasi = '$baseUrl/registrasi';
  static const String lupaPassword = '$baseUrl/lupa-password';
  static const String login = '$baseUrl/login';

  static const String listProduk = '$baseUrl/produk';
  static const String createProduk = '$baseUrl/produk';

  static String detailProduk(int id) => '$baseUrl/produk/$id';
  static String updateProduk(int id) => '$baseUrl/produk/$id/update';
  static String deleteProduk(int id) => '$baseUrl/produk/$id';

  static const String createPemesanan = '$baseUrl/pemesanan';
  static String listPemesanan(int memberId) =>
      '$baseUrl/pemesanan/member/$memberId';
  static String batalkanPemesanan(int id) => '$baseUrl/pemesanan/$id/batal';
  static String ambilAlat(int id) => '$baseUrl/pemesanan/$id/ambil';
  static String kembalikanAlat(int id) => '$baseUrl/pemesanan/$id/kembali';

  static String listSimpan(int memberId) => '$baseUrl/simpan/member/$memberId';
  static const String toggleSimpan = '$baseUrl/simpan/toggle';

  static String updateProfile(int id) => '$baseUrl/profile/$id/update';
  static String ubahPassword(int id) => '$baseUrl/profile/$id/password';
}
