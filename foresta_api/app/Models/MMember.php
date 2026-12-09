<?php

namespace App\Models;

use CodeIgniter\Model;

class MMember extends Model
{
    protected $table = 'member';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'nama',
        'username',
        'email',
        'no_hp',
        'alamat',
        'jenis_identitas',
        'no_identitas',
        'foto_profil',
        'role',
        'password',
        'otp_code',
        'otp_expired_at',
        'is_verified',
    ];
}
