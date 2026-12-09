<?php

namespace App\Models;

use CodeIgniter\Model;

class MDetailPemesanan extends Model
{
    protected $table = 'detail_pemesanan';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'pemesanan_id',
        'produk_id',
        'jumlah',
        'harga_satuan',
        'subtotal',
    ];
}
