String baseUrl = 'http://192.168.1.8:5001';

// auth
String urlRegister = '$baseUrl/user/register';
String urlLogin = '$baseUrl/user/login';

// crud gitar
String inputGitar = '$baseUrl/gitar/create';
String editGitar = '$baseUrl/gitar/edit';
String getAllGitar = '$baseUrl/gitar/getall';
String hapusGitar = '$baseUrl/gitar/hapus';
String getByIdGitar = '$baseUrl/gitar/getbyid';
//transaksi
String createTransaksi = '$baseUrl/transaksi/create';
String getTransaksiUser = '$baseUrl/transaksi/getbyiduser';
String getTransaksiUserLimit = '$baseUrl/transaksi/getbyiduserlimit';
String uploadBuktiPembayaran = '$baseUrl/transaksi/upload-bukti';
