import 'package:flutter/material.dart';
import 'package:uasmobile/screens/admin/crud/edit_gitar_screen.dart';
import 'package:uasmobile/screens/admin/crud/input_gitar_screen.dart';
import 'package:uasmobile/screens/admin/home_admin_screen.dart';
import 'package:uasmobile/screens/user/transaksi/data_transaksi_user.dart';
import 'package:uasmobile/screens/user/transaksi/transaksi_screen.dart';
import 'package:uasmobile/screens/user/gitar/data_gitar_screen.dart';
import 'package:uasmobile/screens/user/home_user_screen.dart';
import 'package:uasmobile/screens/login/login_screen.dart';
import 'package:uasmobile/screens/register/registrasi_screen.dart';
import 'package:uasmobile/screens/user/transaksi/upload_bukti_bayar.dart';

final Map<String, WidgetBuilder> routes = {
  LoginScreen.routeName: (context) => LoginScreen(),
  RegisterScreen.routeName: (context) => RegisterScreen(),

  //routes user biasa
  HomeUserScreen.routeName: (context) => HomeUserScreen(),
  DataGitarScreen.routeName: (context) => DataGitarScreen(),
  TransaksiScreen.routeName: (context) => TransaksiScreen(),
  DataTransaksiScreen.routeName: (context) => DataTransaksiScreen(),
  UploadBuktiBayar.routeName: (context) => UploadBuktiBayar(),
  //routesadmin
  HomeAdminScreen.routeName: (context) => HomeAdminScreen(),
  InputGitarScreen.routeName: (context) => InputGitarScreen(),
  EditGitarScreen.routeName: (context) => EditGitarScreen(),
};
