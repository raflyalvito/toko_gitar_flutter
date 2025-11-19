import 'package:flutter/material.dart';

import 'package:uasmobile/components/user/transaksi/create_transaksi/transaksi_component.dart';
import 'package:uasmobile/size_config.dart';

import 'package:uasmobile/utils/constans.dart';

class TransaksiScreen extends StatelessWidget {
  static var routeName = '/form_transaksi_user_screen';
  static var dataGitar;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    dataGitar = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Menu Transaksi',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: TransaksiComponent(),
    );
  }
}
