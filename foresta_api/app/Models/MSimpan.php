<?php

namespace App\Models;

use CodeIgniter\Model;

class MSimpan extends Model
{
    protected $table = 'simpan';
    protected $primaryKey = 'id';
    protected $allowedFields = ['member_id', 'produk_id'];
}
