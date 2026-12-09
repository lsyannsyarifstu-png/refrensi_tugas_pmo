<?php

namespace App\Controllers;

use App\Models\MLogin;
use App\Models\MMember;

class LoginController extends RestfulController
{
    public function login()
    {
        $email    = $this->request->getVar('email');
        $password = $this->request->getVar('password');

        $model = new MMember();
        $member = $model->where('email', $email)
            ->orWhere('username', $email)
            ->first();

        if (!$member) {
            return $this->responseHasil(400, false, 'Nama pengguna atau kata sandi salah! Silahkan coba lagi');
        }

        if (!password_verify($password, $member['password'])) {
            return $this->responseHasil(400, false, 'Nama pengguna atau kata sandi salah! Silahkan coba lagi');
        }

        $login = new MLogin();
        $authKey = $this->RandomString();
        $login->save([
            'member_id' => $member['id'],
            'auth_key'  => $authKey,
        ]);

        $data = [
            'token' => $authKey,
            'user'  => [
                'id'       => $member['id'],
                'nama'     => $member['nama'],
                'username' => $member['username'],
                'email'    => $member['email'],
                'no_hp'    => $member['no_hp'],
            ],
        ];

        return $this->responseHasil(200, true, $data);
    }

    private function RandomString($length = 100)
    {
        $karakter = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
        $panjangKarakter = strlen($karakter);
        $str = '';
        for ($i = 0; $i < $length; $i++) {
            $str .= $karakter[rand(0, $panjangKarakter - 1)];
        }
        return $str;
    }
}
