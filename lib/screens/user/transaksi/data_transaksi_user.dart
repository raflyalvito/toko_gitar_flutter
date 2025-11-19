import 'package:flutter/material.dart';
import 'package:uasmobile/components/user/transaksi/data_transaksi/data_transaksi_user_component.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class DataTransaksiScreen extends StatelessWidget {
  static var routeName = '/data_transaksi_user_screen';

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Data Transaksi',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: DataTransaksiUserComponent(),
    );
  }
}
