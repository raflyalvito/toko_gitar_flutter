import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/api/config_api.dart';
import 'package:uasmobile/screens/user/transaksi/transaksi_screen.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class GitarComponent extends StatefulWidget {
  @override
  _GitarComponentState createState() => _GitarComponentState();
}

class _GitarComponentState extends State<GitarComponent> {
  Response? response;
  var dio = Dio();
  var dataGitar;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDataGitar();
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
                Container(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: dataGitar == null ? 0 : dataGitar.length,
                    itemBuilder: (BuildContext context, int index) {
                      return cardGitar(dataGitar[index]);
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

  Widget cardGitar(data) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          TransaksiScreen.routeName,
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
              child: Image.network('$baseUrl/${data['gambar']}'),
            ),
            title: Text(
              '${data['nama']}',
              style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${data['merk']}',
                  style: TextStyle(
                    color: mTitleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${data['tipe']}',
                  style: TextStyle(
                    color: mTitleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Harga: Rp. ${data['harga']}',
                  style: TextStyle(
                    color: mTitleColor,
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

  void getDataGitar() async {
    utilApss.showLoading(context);
    bool status;
    var msg;
    try {
      response = await dio.get(getAllGitar);

      status = response!.data['sukses'];
      msg = response!.data['msg'];

      if (status) {
        setState(() {
          dataGitar = response!.data['data'];
          print(dataGitar);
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
