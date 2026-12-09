<?php

namespace App\Controllers;

use App\Models\MMember;

class ProfileController extends RestfulController
{
    public function detail($id)
    {
        $model = new MMember();
        $member = $model->find($id);
        if (!$member) {
            return $this->responseHasil(404, false, 'Member tidak ditemukan');
        }
        unset($member['password']);
        return $this->responseHasil(200, true, $member);
    }

    public function update($id)
    {
        $model = new MMember();
        $member = $model->find($id);
        if (!$member) {
            return $this->responseHasil(404, false, 'Member tidak ditemukan');
        }

        $data = [
            'nama'     => $this->request->getVar('nama') ?? $member['nama'],
            'username' => $this->request->getVar('username') ?? $member['username'],
            'email'    => $this->request->getVar('email') ?? $member['email'],
            'no_hp'    => $this->request->getVar('no_hp') ?? $member['no_hp'],
        ];

        $model->update($id, $data);
        $updated = $model->find($id);
        unset($updated['password']);
        return $this->responseHasil(200, true, $updated);
    }

    public function ubahPassword($id)
    {
        $model = new MMember();
        $member = $model->find($id);
        if (!$member) {
            return $this->responseHasil(404, false, 'Member tidak ditemukan');
        }

        $passwordLama = $this->request->getVar('password_lama');
        $passwordBaru = $this->request->getVar('password_baru');

        if (!password_verify($passwordLama, $member['password'])) {
            return $this->responseHasil(400, false, 'Kata sandi lama tidak sesuai');
        }

        $model->update($id, [
            'password' => password_hash($passwordBaru, PASSWORD_DEFAULT),
        ]);

        return $this->responseHasil(200, true, 'Kata sandi berhasil diubah');
    }
}
