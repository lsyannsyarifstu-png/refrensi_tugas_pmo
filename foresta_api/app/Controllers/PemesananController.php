<?php

namespace App\Controllers;

use App\Models\MDetailPemesanan;
use App\Models\MPembayaran;
use App\Models\MPemesanan;
use App\Models\MPengambilan;
use App\Models\MProduk;

class PemesananController extends RestfulController
{
    public function create()
    {
        $memberId = $this->request->getVar('member_id');
        $produkId = $this->request->getVar('produk_id');
        $jumlah   = (int) ($this->request->getVar('jumlah') ?? 1);
        $tglAmbil = $this->request->getVar('tanggal_ambil');
        $tglKembali = $this->request->getVar('tanggal_kembali');
        $metode   = $this->request->getVar('metode_pembayaran') ?? 'Bayar ditempat';

        $produkModel = new MProduk();
        $produk = $produkModel->find($produkId);
        if (!$produk) {
            return $this->responseHasil(404, false, 'Produk tidak ditemukan');
        }

        $d1 = new \DateTime($tglAmbil);
        $d2 = new \DateTime($tglKembali);
        $durasi = max(1, (int) $d1->diff($d2)->days + 1);

        $subtotal    = (int) $produk['harga'] * $jumlah * $durasi;
        $diskon      = (int) ($this->request->getVar('diskon') ?? 0);
        $totalHarga  = max(0, $subtotal - $diskon);
        $kodeBooking = 'TE' . str_pad((string) rand(100, 999), 3, '0', STR_PAD_LEFT);
        $vaNumber    = '224008142792890';

        $model = new MPemesanan();
        $model->insert([
            'kode_booking'      => $kodeBooking,
            'member_id'         => $memberId,
            'produk_id'         => $produkId,
            'jumlah'            => $jumlah,
            'tanggal_ambil'     => $tglAmbil,
            'tanggal_kembali'   => $tglKembali,
            'durasi_hari'       => $durasi,
            'metode_pembayaran' => $metode,
            'subtotal'          => $subtotal,
            'diskon'            => $diskon,
            'total_harga'       => $totalHarga,
            'status_pembayaran' => 'Belum Lunas',
            'status_pesanan'    => 'Aktif',
            'va_number'         => $vaNumber,
        ]);

        $pemesananId = $model->getInsertID();

        (new MDetailPemesanan())->insert([
            'pemesanan_id' => $pemesananId,
            'produk_id'    => $produkId,
            'jumlah'       => $jumlah,
            'harga_satuan' => $produk['harga'],
            'subtotal'     => $subtotal,
        ]);

        (new MPembayaran())->insert([
            'pemesanan_id'      => $pemesananId,
            'metode_pembayaran' => $metode,
            'va_number'         => $vaNumber,
            'kode_qris'         => 'QRIS-FORESTA-' . $kodeBooking . '-' . $totalHarga,
            'jumlah_bayar'      => $totalHarga,
            'batas_waktu_bayar' => date('Y-m-d H:i:s', strtotime('+24 hours')),
            'status_pembayaran' => 'Belum Lunas',
        ]);

        (new MPengambilan())->insert([
            'pemesanan_id'       => $pemesananId,
            'jenis_jaminan'      => $this->request->getVar('jenis_jaminan') ?? 'e-KTP',
            'status_pengambilan' => 'Menunggu',
        ]);

        $pesanan = $model->find($pemesananId);
        $pesanan['nama_produk']        = $produk['nama_produk'];
        $pesanan['kategori']           = $produk['kategori'];
        $pesanan['gambar']             = $produk['gambar'];
        $pesanan['status_pengambilan'] = 'Menunggu';

        return $this->responseHasil(200, true, $pesanan);
    }

    public function listByMember($memberId)
    {
        $db = \Config\Database::connect();
        $builder = $db->table('pemesanan p');
        $builder->select(
            'p.*, pr.nama_produk, pr.kategori, pr.gambar, pr.harga as harga_satuan, ' .
            'pg.status_pengambilan, pg.jenis_jaminan, pg.no_jaminan, pg.waktu_ambil, ' .
            'pk.tanggal_dikembalikan, pk.hari_terlambat, pk.denda_keterlambatan, ' .
            'pk.kondisi_kembali, pk.biaya_kerusakan, pk.total_denda, pk.status_denda, pk.catatan_kembali'
        );
        $builder->join('produk pr', 'pr.id = p.produk_id');
        $builder->join('pengambilan pg', 'pg.pemesanan_id = p.id', 'left');
        $builder->join('pengembalian pk', 'pk.pemesanan_id = p.id', 'left');
        $builder->where('p.member_id', $memberId);
        $builder->orderBy('p.id', 'DESC');

        $status = $this->request->getGet('status');
        if (!empty($status) && $status !== 'Semua') {
            $builder->where('p.status_pesanan', $status);
        }

        return $this->responseHasil(200, true, $builder->get()->getResultArray());
    }

    public function batalkan($id)
    {
        $model = new MPemesanan();
        $pesanan = $model->find($id);
        if (!$pesanan) {
            return $this->responseHasil(404, false, 'Pesanan tidak ditemukan');
        }

        $model->update($id, [
            'status_pesanan'    => 'Dibatalkan',
            'status_pembayaran' => 'Dibatalkan',
        ]);
        return $this->responseHasil(200, true, $model->find($id));
    }
}
