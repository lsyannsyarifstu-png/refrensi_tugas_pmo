<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->post('/registrasi', 'RegistrasiController::registrasi');
$routes->post('/lupa-password', 'RegistrasiController::resetPassword');
$routes->post('/login', 'LoginController::login');

$routes->group('produk', function ($routes) {
    $routes->post('/', 'ProdukController::create');
    $routes->get('/', 'ProdukController::list');
    $routes->get('(:segment)', 'ProdukController::detail/$1');
    $routes->put('(:segment)', 'ProdukController::ubah/$1');
    $routes->post('(:segment)/update', 'ProdukController::ubah/$1');
    $routes->delete('(:segment)', 'ProdukController::hapus/$1');
});

$routes->group('pemesanan', function ($routes) {
    $routes->post('/', 'PemesananController::create');
    $routes->get('member/(:segment)', 'PemesananController::listByMember/$1');
    $routes->post('(:segment)/batal', 'PemesananController::batalkan/$1');
    $routes->post('(:segment)/ambil', 'PengembalianController::ambilAlat/$1');
    $routes->post('(:segment)/kembali', 'PengembalianController::kembalikanAlat/$1');
});

$routes->group('simpan', function ($routes) {
    $routes->get('member/(:segment)', 'SimpanController::listByMember/$1');
    $routes->post('toggle', 'SimpanController::toggle');
});

$routes->group('profile', function ($routes) {
    $routes->get('(:segment)', 'ProfileController::detail/$1');
    $routes->post('(:segment)/update', 'ProfileController::update/$1');
    $routes->post('(:segment)/password', 'ProfileController::ubahPassword/$1');
});
