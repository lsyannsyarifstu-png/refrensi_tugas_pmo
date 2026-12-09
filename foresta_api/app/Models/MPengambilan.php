<?php

namespace App\Models;

use CodeIgniter\Model;

class MPengambilan extends Model
{
    protected $table = 'pengambilan';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'pemesanan_id',
        'petugas_id',
        'waktu_ambil',
        'jenis_jaminan',
        'no_jaminan',
        'kondisi_awal',
        'catatan_ambil',
        'status_pengambilan',
    ];
}
