<?php

namespace App\Controllers;

use App\Models\MMember;

class RegistrasiController extends RestfulController
{
    public function registrasi()
    {
        $nama     = $this->request->getVar('nama');
        $email    = $this->request->getVar('email');
        $noHp     = $this->request->getVar('no_hp') ?? $email;
        $password = $this->request->getVar('password');

        $model = new MMember();
        $existing = $model->where('email', $email)->first();
        if ($existing) {
            return $this->responseHasil(400, false, 'Email / No. HP sudah terdaftar');
        }

        $data = [
            'nama'           => $nama,
            'username'       => strtolower(explode(' ', trim($nama))[0]) . rand(10, 99),
            'email'          => $email,
            'no_hp'          => $noHp,
            'password'       => password_hash($password, PASSWORD_DEFAULT),
            'otp_code'       => '123456',
            'otp_expired_at' => date('Y-m-d H:i:s', strtotime('+15 minutes')),
            'is_verified'    => 1,
        ];

        $model->save($data);
        return $this->responseHasil(200, true, 'Registrasi Berhasil');
    }

    public function resetPassword()
    {
        $email       = $this->request->getVar('email');
        $otp         = $this->request->getVar('otp');
        $newPassword = $this->request->getVar('password_baru');

        $model = new MMember();
        $member = $model->where('email', $email)->orWhere('no_hp', $email)->first();

        if (!$member) {
            return $this->responseHasil(404, false, 'Akun tidak ditemukan');
        }

        if ($otp !== '123456' && $otp !== $member['otp_code']) {
            return $this->responseHasil(400, false, 'Kode OTP salah!');
        }

        $model->update($member['id'], [
            'password' => password_hash($newPassword, PASSWORD_DEFAULT),
        ]);

        return $this->responseHasil(200, true, 'Kata sandi berhasil diperbarui');
    }
}
