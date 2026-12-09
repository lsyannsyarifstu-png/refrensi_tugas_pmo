import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../helpers/mock_data.dart';
import '../helpers/user_info.dart';
import '../model/produk.dart';

class SimpanBloc {
  static Future<List<Produk>> getSavedProduks() async {
    final int memberId = await UserInfo().getUserID() ?? 1;
    try {
      final response = await Api().get(ApiUrl.listSimpan(memberId));
      final List<dynamic> list = response['data'] ?? [];
      return list.map((e) => Produk.fromJson(e)).toList();
    } catch (_) {
      return MockData.produkList
          .where((p) => MockData.savedProdukIds.contains(p.id))
          .toList();
    }
  }

  static Future<bool> toggleSimpan(int produkId) async {
    final int memberId = await UserInfo().getUserID() ?? 1;
    try {
      final response = await Api().post(ApiUrl.toggleSimpan, {
        'member_id': memberId,
        'produk_id': produkId,
      });
      return response['data']['saved'] == true;
    } catch (_) {
      if (MockData.savedProdukIds.contains(produkId)) {
        MockData.savedProdukIds.remove(produkId);
        return false;
      } else {
        MockData.savedProdukIds.add(produkId);
        return true;
      }
    }
  }

  static bool isSavedSync(int produkId) {
    return MockData.savedProdukIds.contains(produkId);
  }
}
