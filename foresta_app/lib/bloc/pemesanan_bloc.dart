import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../helpers/mock_data.dart';
import '../helpers/user_info.dart';
import '../model/pemesanan.dart';
import '../model/produk.dart';

class PemesananBloc {
  static Future<Pemesanan> createPemesanan({
    required Produk produk,
    required int jumlah,
    required DateTime tanggalAmbil,
    required DateTime tanggalKembali,
    required String metodePembayaran,
    int diskon = 0,
  }) async {
    final int memberId = await UserInfo().getUserID() ?? 1;
    final String tglAmbilStr = tanggalAmbil.toIso8601String().split('T').first;
    final String tglKembaliStr =
        tanggalKembali.toIso8601String().split('T').first;

    try {
      final body = {
        'member_id': memberId,
        'produk_id': produk.id,
        'jumlah': jumlah,
        'tanggal_ambil': tglAmbilStr,
        'tanggal_kembali': tglKembaliStr,
        'metode_pembayaran': metodePembayaran,
        'diskon': diskon,
      };
      final response = await Api().post(ApiUrl.createPemesanan, body);
      return Pemesanan.fromJson(response['data']);
    } catch (_) {
      final durasi = tanggalKembali.difference(tanggalAmbil).inDays + 1;
      final durasiFinal = durasi < 1 ? 1 : durasi;
      final subtotal = (produk.hargaProduk ?? 0) * jumlah * durasiFinal;
      final total = (subtotal - diskon) < 0 ? 0 : (subtotal - diskon);
      final newId = MockData.pemesananList.length + 1;
      final kode = 'TE${newId.toString().padLeft(3, '0')}';

      final pesanan = Pemesanan(
        id: newId,
        kodeBooking: kode,
        memberId: memberId,
        produkId: produk.id ?? 1,
        namaProduk: produk.namaProduk ?? 'Produk',
        kategori: produk.kategori ?? 'Tenda',
        jumlah: jumlah,
        tanggalAmbil: tglAmbilStr,
        tanggalKembali: tglKembaliStr,
        durasiHari: durasiFinal,
        metodePembayaran: metodePembayaran,
        subtotal: subtotal,
        diskon: diskon,
        totalHarga: total,
      );
      MockData.pemesananList.insert(0, pesanan);
      return pesanan;
    }
  }

  static Future<List<Pemesanan>> getPemesanan({String? status}) async {
    final int memberId = await UserInfo().getUserID() ?? 1;
    try {
      String url = ApiUrl.listPemesanan(memberId);
      if (status != null && status != 'Semua') {
        url = '$url?status=${Uri.encodeComponent(status)}';
      }
      final response = await Api().get(url);
      final List<dynamic> list = response['data'] ?? [];
      return list.map((e) => Pemesanan.fromJson(e)).toList();
    } catch (_) {
      return MockData.pemesananList.where((p) {
        if (status == null || status == 'Semua') return true;
        return p.statusPesanan == status;
      }).toList();
    }
  }

  static Future<bool> batalkanPemesanan(int id) async {
    try {
      await Api().post(ApiUrl.batalkanPemesanan(id), {});
      return true;
    } catch (_) {
      final index = MockData.pemesananList.indexWhere((e) => e.id == id);
      if (index != -1) {
        MockData.pemesananList[index].statusPesanan = 'Dibatalkan';
      }
      return true;
    }
  }

  static Future<bool> ambilAlat(int id, {String jenisJaminan = 'e-KTP'}) async {
    try {
      await Api().post(ApiUrl.ambilAlat(id), {'jenis_jaminan': jenisJaminan});
      return true;
    } catch (_) {
      final index = MockData.pemesananList.indexWhere((e) => e.id == id);
      if (index != -1) {
        final p = MockData.pemesananList[index];
        p.statusPengambilan = 'Sudah Diambil';
        p.statusPesanan = 'Sedang Disewa';
        p.statusPembayaran = 'Lunas';
        p.jenisJaminan = jenisJaminan;
        p.waktuAmbil = DateTime.now().toString().substring(0, 19);
      }
      return true;
    }
  }

  static Future<bool> kembalikanAlat(
    int id, {
    String kondisiKembali = 'Baik',
    int biayaKerusakan = 0,
    String catatan = 'Alat dikembalikan lengkap.',
  }) async {
    try {
      await Api().post(ApiUrl.kembalikanAlat(id), {
        'kondisi_kembali': kondisiKembali,
        'biaya_kerusakan': biayaKerusakan,
        'catatan_kembali': catatan,
      });
      return true;
    } catch (_) {
      final index = MockData.pemesananList.indexWhere((e) => e.id == id);
      if (index != -1) {
        final p = MockData.pemesananList[index];
        p.statusPesanan = 'Selesai';
        p.statusPembayaran = 'Lunas';
        p.tanggalDikembalikan = DateTime.now().toString().substring(0, 19);
        p.kondisiKembali = kondisiKembali;
        p.biayaKerusakan = biayaKerusakan;
        p.totalDenda = p.dendaKeterlambatan + biayaKerusakan;
        p.statusDenda = p.totalDenda > 0 ? 'Belum Dibayar' : 'Tidak Ada';
        p.catatanKembali = catatan;
      }
      return true;
    }
  }
}
