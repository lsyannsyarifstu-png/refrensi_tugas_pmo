<?php

namespace App\Models;

use CodeIgniter\Model;

class MPembayaran extends Model
{
    protected $table = 'pembayaran';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'pemesanan_id',
        'metode_pembayaran',
        'va_number',
        'kode_qris',
        'jumlah_bayar',
        'batas_waktu_bayar',
        'waktu_bayar',
        'status_pembayaran',
        'bukti_bayar',
    ];
}
