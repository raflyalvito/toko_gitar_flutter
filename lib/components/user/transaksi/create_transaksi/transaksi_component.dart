import 'package:flutter/material.dart';
import 'package:uasmobile/components/user/transaksi/create_transaksi/form_transaksi_component.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class TransaksiComponent extends StatefulWidget {
  const TransaksiComponent({Key? key}) : super(key: key);

  @override
  _TransaksiComponentState createState() => _TransaksiComponentState();
}

class _TransaksiComponentState extends State<TransaksiComponent> {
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
                Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text('Transaksi !', style: mTitleStyle)],
                  ),
                ),
                SizedBox(height: 20),
                FormTransaksiComponent(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
