import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/api/config_api.dart';
import 'package:uasmobile/screens/user/home_user_screen.dart';
import 'package:uasmobile/screens/user/transaksi/upload_bukti_bayar.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class DataTransaksiUserComponent extends StatefulWidget {
  @override
  _DataTransaksiUserComponentState createState() =>
      _DataTransaksiUserComponentState();
}

class _DataTransaksiUserComponentState
    extends State<DataTransaksiUserComponent> {
  Response? response;
  var dio = Dio();
  var dataTransaksi;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDataTransaksi();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenHeight(20),
        ),
        child: ListView(
          children: [
            SizedBox(height: 15),

            SizedBox(height: 10),

            // List data transaksi
            if (dataTransaksi == null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "Memuat data transaksi...",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else if (dataTransaksi.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "Belum ada transaksi.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ...List.generate(
                dataTransaksi.length,
                (index) => cardTransaksi(dataTransaksi[index]),
              ),
          ],
        ),
      ),
    );
  }

  Widget cardTransaksi(data) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          UploadBuktiBayar.routeName,
          arguments: data,
        );
      },
      child: Card(
        elevation: 10.0,
        margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
        child: Container(
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ),
            leading: Container(
              padding: EdgeInsets.only(right: 12.0),
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(width: 1.0, color: Colors.white24),
                ),
              ),
              child: Image.network('$baseUrl/${data['dataBarang']['gambar']}'),
            ),
            title: Text(
              '${data['dataBarang']['nama']}',
              style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Harga',
                  style: TextStyle(
                    color: mTitleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${data['harga']}'),
                Text(
                  'Jumlah Beli',
                  style: TextStyle(
                    color: mTitleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text('${data['jumlah']}'),
                Text(
                  'Total',
                  style: TextStyle(
                    color: mTitleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${data['total']}'),
                data['buktiPembayaran'] == null
                    ? Text(
                        'Pending',
                        style: TextStyle(
                          color: kColorYellow,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : Text(
                        'Berhasil',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ],
            ),
            trailing: Icon(
              Icons.keyboard_arrow_right,
              color: mTitleColor,
              size: 30.0,
            ),
          ),
        ),
      ),
    );
  }

  void getDataTransaksi() async {
    utilApss.showLoading(context);
    bool status;
    var msg;
    try {
      response = await dio.get(
        '$getTransaksiUser/${HomeUserScreen.dataUserLogin['_id']}',
      );

      status = response!.data['sukses'];
      msg = response!.data['msg'];

      if (status) {
        setState(() {
          dataTransaksi = response!.data['data'];
          //print(dataTransaksi);
        });
        utilApss.hideLoading(context);
      } else {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Peringatan',
          desc: '$msg',
          btnOkOnPress: () {
            utilApss.hideLoading(context);
          },
        ).show();
      }
    } catch (e) {
      print(e);
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Peringatan',
        desc: 'Terjadi Kesalahan Pada Server Kami !!!',
        btnOkOnPress: () {
          utilApss.hideLoading(context);
        },
      ).show();
    }
  }
}
