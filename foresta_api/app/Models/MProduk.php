<?php

namespace App\Models;

use CodeIgniter\Model;

class MProduk extends Model
{
    protected $table = 'produk';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'kode_produk',
        'nama_produk',
        'kategori',
        'merk',
        'spesifikasi_singkat',
        'deskripsi',
        'kelengkapan',
        'harga',
        'stok',
        'status',
        'is_populer',
        'gambar',
    ];
}
