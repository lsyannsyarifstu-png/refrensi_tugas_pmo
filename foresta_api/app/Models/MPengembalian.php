<?php

namespace App\Models;

use CodeIgniter\Model;

class MPengembalian extends Model
{
    protected $table = 'pengembalian';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'pemesanan_id',
        'petugas_id',
        'tanggal_dikembalikan',
        'hari_terlambat',
        'denda_keterlambatan',
        'kondisi_kembali',
        'biaya_kerusakan',
        'total_denda',
        'status_denda',
        'jaminan_dikembalikan',
        'catatan_kembali',
    ];
}
