import 'package:flutter/material.dart';
import 'package:uasmobile/routes.dart';
import 'package:uasmobile/screens/login/login_screen.dart';
import 'package:uasmobile/theme.dart';

void main() async {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Gitar',
      theme: theme(),
      initialRoute: LoginScreen.routeName,
      routes: routes,
    ),
  );
}
