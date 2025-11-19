import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/api/config_api.dart';
import 'package:uasmobile/screens/user/gitar/data_gitar_screen.dart';
import 'package:uasmobile/screens/user/home_user_screen.dart';
import 'package:uasmobile/screens/user/transaksi/data_transaksi_user.dart';

import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class HomeUserComponent extends StatefulWidget {
  const HomeUserComponent({Key? key}) : super(key: key);

  @override
  _HomeUserComponentState createState() => _HomeUserComponentState();
}

class _HomeUserComponentState extends State<HomeUserComponent> {
  Response? response;
  var dio = Dio();
  var dataTransaksi;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDataTransaksi();
    });
  }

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Text('Layanan', style: mTitleStyle),
                ),
                menuLayanan(),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Text('Data Transaksi Anda', style: mTitleStyle),
                ),
                Container(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: dataTransaksi == null ? 0 : dataTransaksi.length,
                    itemBuilder: (BuildContext context, int index) {
                      return cardTransaksi(dataTransaksi[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget menuLayanan() {
    return Container(
      height: 70,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, DataGitarScreen.routeName);
                  },
                  child: Container(
                    margin: EdgeInsets.only(left: 8, right: 8),
                    padding: EdgeInsets.only(left: 16),
                    height: 64,
                    decoration: BoxDecoration(
                      color: mFillColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: mBorderColor, width: 1),
                    ),
                    child: Row(
                      children: [
                        Image.network(
                          'https://cdn-icons-png.flaticon.com/32/2099/2099125.png',
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Gitar', style: mServiceTitleStyle),
                              SizedBox(height: 2),
                              Text(
                                'List Data Gitar',
                                style: mServiceSubtitleStyle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, DataTransaksiScreen.routeName);
                  },
                  child: Container(
                    margin: EdgeInsets.only(left: 8, right: 8),
                    padding: EdgeInsets.only(left: 16),
                    height: 64,
                    decoration: BoxDecoration(
                      color: mFillColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: mBorderColor, width: 1),
                    ),
                    child: Row(
                      children: [
                        Image.network(
                          'https://cdn-icons-png.flaticon.com/32/2856/2856892.png',
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Transaksi', style: mServiceTitleStyle),
                              SizedBox(height: 2),
                              Text(
                                ' Data Transaksi ',
                                style: mServiceSubtitleStyle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget cardTransaksi(data) {
    return GestureDetector(
      onTap: () {},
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
        '$getTransaksiUserLimit/${HomeUserScreen.dataUserLogin['_id']}',
      );

      status = response!.data['sukses'];
      msg = response!.data['msg'];

      if (status) {
        setState(() {
          dataTransaksi = response!.data['data'];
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
