import 'package:flutter/material.dart';
import 'package:uasmobile/components/user/transaksi/upload_bukti_bayar/form_upload_bukti_bayar.dart';

import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class UploadBayarComponent extends StatefulWidget {
  @override
  State<UploadBayarComponent> createState() => _UploadBayarState();
}

class _UploadBayarState extends State<UploadBayarComponent> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenHeight(20),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: SizeConfig.screenHeight * 0.04),
                Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Upload Bukti !!!", style: mTitleStyle)],
                  ),
                ),
                SizedBox(height: 20),
                FormUploadBuktiBayar(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
