<?php

namespace App\Controllers;

use App\Models\MProduk;

class ProdukController extends RestfulController
{
    public function create()
    {
        $data = [
            'kode_produk'         => $this->request->getVar('kode_produk'),
            'nama_produk'         => $this->request->getVar('nama_produk'),
            'kategori'            => $this->request->getVar('kategori') ?? 'Tenda',
            'merk'                => $this->request->getVar('merk') ?? 'Eiger',
            'spesifikasi_singkat' => $this->request->getVar('spesifikasi_singkat') ?? '-',
            'deskripsi'           => $this->request->getVar('deskripsi') ?? '-',
            'kelengkapan'         => $this->request->getVar('kelengkapan') ?? '-',
            'harga'               => $this->request->getVar('harga'),
            'stok'                => $this->request->getVar('stok') ?? 5,
            'status'              => $this->request->getVar('status') ?? 'Tersedia',
            'is_populer'          => $this->request->getVar('is_populer') ?? 0,
            'gambar'              => $this->request->getVar('gambar'),
        ];

        $model = new MProduk();
        $model->insert($data);
        $produk = $model->find($model->getInsertID());
        return $this->responseHasil(200, true, $produk);
    }

    public function list()
    {
        $model = new MProduk();
        $kategori = $this->request->getGet('kategori');
        $search   = $this->request->getGet('q');

        if (!empty($kategori) && $kategori !== 'Semua') {
            $model->where('kategori', $kategori);
        }
        if (!empty($search)) {
            $model->like('nama_produk', $search);
        }

        return $this->responseHasil(200, true, $model->findAll());
    }

    public function detail($id)
    {
        $model = new MProduk();
        return $this->responseHasil(200, true, $model->find($id));
    }

    public function ubah($id)
    {
        $data = [
            'kode_produk' => $this->request->getVar('kode_produk'),
            'nama_produk' => $this->request->getVar('nama_produk'),
            'harga'       => $this->request->getVar('harga'),
        ];

        $model = new MProduk();
        $model->update($id, $data);
        return $this->responseHasil(200, true, $model->find($id));
    }

    public function hapus($id)
    {
        $model = new MProduk();
        return $this->responseHasil(200, true, $model->delete($id));
    }
}
