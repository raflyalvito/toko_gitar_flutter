import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uasmobile/api/config_api.dart';

import 'package:uasmobile/components/default_button_custom_color.dart';

import 'package:uasmobile/screens/user/home_user_screen.dart';
import 'package:uasmobile/screens/user/transaksi/upload_bukti_bayar.dart';

import 'package:uasmobile/utils/constans.dart';
import 'package:uasmobile/size_config.dart';

class FormUploadBuktiBayar extends StatefulWidget {
  @override
  State<FormUploadBuktiBayar> createState() => _FormUploadBuktiBayarState();
}

class _FormUploadBuktiBayarState extends State<FormUploadBuktiBayar> {
  FocusNode focusNode = FocusNode();

  Response? response;
  var dio = Dio();

  File? image;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          image == null
              ? Container()
              : Image.file(width: 200, height: 200, fit: BoxFit.cover, image!),
          SizedBox(height: getProportionateScreenHeight(20)),
          DefaultButtonCustomeColor(
            color: kColorBlue,
            text: "Pilih Bukti Pembayaran",
            press: () {
              pilihGambar();
            },
          ),
          SizedBox(height: getProportionateScreenHeight(30)),
          DefaultButtonCustomeColor(
            color: kPrimaryColor,
            text: "Submit",
            press: () {
              uploadBukti(image!.path);
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Future pilihGambar() async {
    try {
      final ImagePicker picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image == null) return;
      final imageTemp = File(image.path);
      setState(() => this.image = imageTemp);
    } on PlatformException catch (e) {
      print('Gagal mengambil foto : $e');
    }
  }

  void uploadBukti(gambar) async {
    utilApss.showLoading(context);
    bool status;
    var msg;
    try {
      var formData = FormData.fromMap({
        'buktiPembayaran': await MultipartFile.fromFile(gambar),
      });

      response = await dio.put(
        '$uploadBuktiPembayaran/${UploadBuktiBayar.dataTransaksi['_id']}',
        data: formData,
      );
      status = response!.data['sukses'];
      msg = response!.data['msg'];
      if (status) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.rightSlide,
          title: 'Peringatan',
          desc: '$msg',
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
          desc: '$msg',
          btnOkOnPress: () {
            utilApss.hideLoading(context);
          },
        ).show();
      }
    } catch (e) {
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Peringatan',
        desc: 'Terjadi Kesalahan Pada Server Kami!!!',
        btnOkOnPress: () {
          utilApss.hideLoading(context);
        },
      ).show();
    }
  }
}
