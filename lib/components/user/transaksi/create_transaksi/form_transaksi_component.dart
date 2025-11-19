import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinbox/material.dart';
import 'package:uasmobile/api/config_api.dart';
import 'package:uasmobile/components/default_button_custom_color.dart';
import 'package:uasmobile/screens/user/transaksi/transaksi_screen.dart';
import 'package:uasmobile/screens/user/home_user_screen.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class FormTransaksiComponent extends StatefulWidget {
  @override
  _FormTransaksiComponentState createState() => _FormTransaksiComponentState();
}

class _FormTransaksiComponentState extends State<FormTransaksiComponent> {
  Response? response;
  var dio = Dio();

  var totalBayar = 0.0;
  var jumlahBeli = 0.0;
  var hargaBarang = TransaksiScreen.dataGitar['harga'];

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          Image.network(
            '$baseUrl/${TransaksiScreen.dataGitar['gambar']}',
            fit: BoxFit.cover,
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Nama Barang', style: mTitleStyle)],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('${TransaksiScreen.dataGitar['nama']}')],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10, top: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Tipe', style: mTitleStyle)],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('${TransaksiScreen.dataGitar['tipe']}')],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10, top: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Harga', style: mTitleStyle)],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('${TransaksiScreen.dataGitar['harga']}')],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10, top: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Merek', style: mTitleStyle)],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('${TransaksiScreen.dataGitar['merk']}')],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 10, top: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Jumlah Beli', style: mTitleStyle)],
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 10, top: 3),
            child: SpinBox(
              min: 0,
              max: 100,
              value: 0,
              onChanged: (value) {
                setState(() {
                  jumlahBeli = value;
                  totalBayar = jumlahBeli * hargaBarang;
                });
              },
            ),
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10, top: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text('Total', style: mTitleStyle)],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 10, top: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text('$totalBayar', style: mTitleStyle)],
                ),
              ),
            ],
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          DefaultButtonCustomeColor(
            color: kPrimaryColor,
            text: 'Beli',
            press: () {
              if (totalBayar <= 0 || jumlahBeli <= 0) {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.info,
                  animType: AnimType.rightSlide,
                  title: 'Peringatan',
                  desc: 'Jumlah Pembelian Tidak Boleh Nol',
                  btnOkOnPress: () {},
                ).show();
              } else {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.info,
                  animType: AnimType.rightSlide,
                  title: 'Peringatan',
                  desc:
                      'Yakin Ingin Membeli ${TransaksiScreen.dataGitar['nama']}?... ',
                  btnOkOnPress: () {
                    prosesTransaksi(
                      TransaksiScreen.dataGitar['_id'],
                      HomeUserScreen.dataUserLogin['_id'],
                      jumlahBeli,
                      hargaBarang,
                      totalBayar,
                    );
                  },
                  btnCancelOnPress: () {},
                ).show();
              }
            },
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
        ],
      ),
    );
  }

  void prosesTransaksi(idBarang, idUser, jumlah, harga, total) async {
    utilApss.showLoading(context);

    bool status;
    var msg;

    try {
      response = await dio.post(
        createTransaksi,
        data: {
          'idBarang': idBarang,
          'idUser': idUser,
          'jumlah': jumlah,
          'harga': harga,
          'total': total,
        },
      );
      //print("Response Data: ${response!.data}");

      status = response!.data['sukses'];
      msg = response!.data['msg'];
      if (status) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.rightSlide,
          title: 'Peringatan',
          desc: 'Berhasil Transaksi',
          btnOkOnPress: () {
            utilApss.hideLoading(context);
            Navigator.pushNamed(
              context,
              HomeUserScreen.routeName,
              arguments: HomeUserScreen.dataUserLogin,
            );
          },
        ).show();
      } else {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Peringatan',
          desc: 'Gagal Transaksi => $msg',
          btnOkOnPress: () {
            utilApss.hideLoading(context);
          },
        ).show();
      }
    } catch (e) {
      utilApss.hideLoading(context);
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Peringatan',
        desc: 'Terjadi Kesalahan Pada Server',
        btnOkOnPress: () {
          utilApss.hideLoading(context);
        },
      ).show();
    }
  }
}
