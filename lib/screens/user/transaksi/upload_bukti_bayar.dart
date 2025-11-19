import 'package:flutter/material.dart';
import 'package:uasmobile/components/user/transaksi/upload_bukti_bayar/upload_bukti_bayar_component.dart';
import 'package:uasmobile/size_config.dart';

import 'package:uasmobile/utils/constans.dart';

class UploadBuktiBayar extends StatelessWidget {
  static var routeName = '/upload_bukti_bayar_screen';
  static var dataTransaksi;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    dataTransaksi = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Upload Bukti Bayar',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: UploadBayarComponent(),
    );
  }
}
