<?php

namespace App\Controllers;

use App\Models\MPemesanan;
use App\Models\MPengambilan;
use App\Models\MPengembalian;
use App\Models\MProduk;

class PengembalianController extends RestfulController
{
    public function ambilAlat($pemesananId)
    {
        $pemesananModel = new MPemesanan();
        $pesanan = $pemesananModel->find($pemesananId);
        if (!$pesanan) {
            return $this->responseHasil(404, false, 'Pemesanan tidak ditemukan');
        }

        $pengambilanModel = new MPengambilan();
        $existing = $pengambilanModel->where('pemesanan_id', $pemesananId)->first();

        $data = [
            'pemesanan_id'       => $pemesananId,
            'petugas_id'         => $this->request->getVar('petugas_id'),
            'waktu_ambil'        => date('Y-m-d H:i:s'),
            'jenis_jaminan'      => $this->request->getVar('jenis_jaminan') ?? 'e-KTP',
            'no_jaminan'         => $this->request->getVar('no_jaminan'),
            'kondisi_awal'       => $this->request->getVar('kondisi_awal') ?? 'Baik',
            'catatan_ambil'      => $this->request->getVar('catatan_ambil'),
            'status_pengambilan' => 'Sudah Diambil',
        ];

        if ($existing) {
            $pengambilanModel->update($existing['id'], $data);
        } else {
            $pengambilanModel->insert($data);
        }

        $pemesananModel->update($pemesananId, [
            'status_pesanan'    => 'Sedang Disewa',
            'status_pembayaran' => 'Lunas',
        ]);

        return $this->responseHasil(200, true, $pengambilanModel->where('pemesanan_id', $pemesananId)->first());
    }

    public function kembalikanAlat($pemesananId)
    {
        $pemesananModel = new MPemesanan();
        $pesanan = $pemesananModel->find($pemesananId);
        if (!$pesanan) {
            return $this->responseHasil(404, false, 'Pemesanan tidak ditemukan');
        }

        $produkModel = new MProduk();
        $produk = $produkModel->find($pesanan['produk_id']);
        $dendaPerHari = (int) ($produk['denda_per_hari'] ?? 20000);

        $tglKembaliRencana = new \DateTime($pesanan['tanggal_kembali']);
        $tglDikembalikan   = new \DateTime(date('Y-m-d'));
        $hariTerlambat = 0;
        if ($tglDikembalikan > $tglKembaliRencana) {
            $hariTerlambat = (int) $tglKembaliRencana->diff($tglDikembalikan)->days;
        }

        $dendaKeterlambatan = $hariTerlambat * $dendaPerHari * (int) $pesanan['jumlah'];
        $biayaKerusakan     = (int) ($this->request->getVar('biaya_kerusakan') ?? 0);
        $totalDenda         = $dendaKeterlambatan + $biayaKerusakan;

        $pengembalianModel = new MPengembalian();
        $existing = $pengembalianModel->where('pemesanan_id', $pemesananId)->first();

        $data = [
            'pemesanan_id'         => $pemesananId,
            'petugas_id'           => $this->request->getVar('petugas_id'),
            'tanggal_dikembalikan' => date('Y-m-d H:i:s'),
            'hari_terlambat'       => $hariTerlambat,
            'denda_keterlambatan'  => $dendaKeterlambatan,
            'kondisi_kembali'      => $this->request->getVar('kondisi_kembali') ?? 'Baik',
            'biaya_kerusakan'      => $biayaKerusakan,
            'total_denda'          => $totalDenda,
            'status_denda'         => $totalDenda > 0 ? 'Belum Dibayar' : 'Tidak Ada',
            'jaminan_dikembalikan' => 1,
            'catatan_kembali'      => $this->request->getVar('catatan_kembali') ?? 'Alat dikembalikan lengkap.',
        ];

        if ($existing) {
            $pengembalianModel->update($existing['id'], $data);
        } else {
            $pengembalianModel->insert($data);
        }

        $pemesananModel->update($pemesananId, [
            'status_pesanan'    => 'Selesai',
            'status_pembayaran' => 'Lunas',
        ]);

        return $this->responseHasil(200, true, $pengembalianModel->where('pemesanan_id', $pemesananId)->first());
    }
}
