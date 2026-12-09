import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../helpers/mock_data.dart';
import '../model/produk.dart';

class ProdukBloc {
  static Future<List<Produk>> getProduks({
    String? kategori,
    String? query,
  }) async {
    try {
      String url = ApiUrl.listProduk;
      final List<String> params = [];
      if (kategori != null && kategori.isNotEmpty && kategori != 'Semua') {
        params.add('kategori=${Uri.encodeComponent(kategori)}');
      }
      if (query != null && query.isNotEmpty) {
        params.add('q=${Uri.encodeComponent(query)}');
      }
      if (params.isNotEmpty) {
        url = '$url?${params.join('&')}';
      }

      final response = await Api().get(url);
      final List<dynamic> list = response['data'] ?? [];
      return list.map((e) => Produk.fromJson(e)).toList();
    } catch (_) {
      return MockData.produkList.where((p) {
        final matchKategori = kategori == null ||
            kategori == 'Semua' ||
            p.kategori == kategori;
        final matchQuery = query == null ||
            query.isEmpty ||
            (p.namaProduk ?? '').toLowerCase().contains(query.toLowerCase());
        return matchKategori && matchQuery;
      }).toList();
    }
  }
}
