<?php

namespace App\Models;

use CodeIgniter\Model;

class MPemesanan extends Model
{
    protected $table = 'pemesanan';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'kode_booking',
        'member_id',
        'produk_id',
        'jumlah',
        'tanggal_ambil',
        'tanggal_kembali',
        'durasi_hari',
        'metode_pembayaran',
        'subtotal',
        'diskon',
        'total_harga',
        'status_pembayaran',
        'status_pesanan',
        'va_number',
    ];
}
