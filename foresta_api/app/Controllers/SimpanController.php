<?php

namespace App\Controllers;

use App\Models\MSimpan;

class SimpanController extends RestfulController
{
    public function listByMember($memberId)
    {
        $db = \Config\Database::connect();
        $builder = $db->table('simpan s');
        $builder->select('pr.*, s.id as simpan_id');
        $builder->join('produk pr', 'pr.id = s.produk_id');
        $builder->where('s.member_id', $memberId);
        $builder->orderBy('s.id', 'DESC');

        return $this->responseHasil(200, true, $builder->get()->getResultArray());
    }

    public function toggle()
    {
        $memberId = $this->request->getVar('member_id');
        $produkId = $this->request->getVar('produk_id');

        $model = new MSimpan();
        $existing = $model->where('member_id', $memberId)
            ->where('produk_id', $produkId)
            ->first();

        if ($existing) {
            $model->delete($existing['id']);
            return $this->responseHasil(200, true, ['saved' => false]);
        }

        $model->insert([
            'member_id' => $memberId,
            'produk_id' => $produkId,
        ]);

        return $this->responseHasil(200, true, ['saved' => true]);
    }
}
