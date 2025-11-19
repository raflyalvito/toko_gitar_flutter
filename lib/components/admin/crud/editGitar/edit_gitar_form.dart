import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uasmobile/api/config_api.dart';

import 'package:uasmobile/components/default_button_custom_color.dart';
import 'package:uasmobile/screens/admin/crud/edit_gitar_screen.dart';
import 'package:uasmobile/screens/admin/home_admin_screen.dart';

import 'package:uasmobile/utils/constans.dart';
import 'package:uasmobile/size_config.dart';

class FormEditGitar extends StatefulWidget {
  @override
  State<FormEditGitar> createState() => _FormEditGitarState();
}

class _FormEditGitarState extends State<FormEditGitar> {
  final _formKey = GlobalKey<FormState>();
  String? username;
  String? password;
  bool? remember = false;

  TextEditingController txtNamaGitar = TextEditingController(
        text: '${EditGitarScreen.dataGitar['nama']}',
      ),
      txtHargaGitar = TextEditingController(
        text: '${EditGitarScreen.dataGitar['harga']}',
      ),
      txtMerekGitar = TextEditingController(
        text: '${EditGitarScreen.dataGitar['merk']}',
      ),
      txtTipeGitar = TextEditingController(
        text: '${EditGitarScreen.dataGitar['tipe']}',
      );

  FocusNode focusNode = FocusNode();

  Response? response;
  var dio = Dio();

  File? image;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildNamaGitar(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildTipeGitar(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildHargaGitar(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildMerekGitar(),
          SizedBox(height: getProportionateScreenHeight(30)),
          image == null
              ? Image.network('$baseUrl/${EditGitarScreen.dataGitar['gambar']}')
              : Image.file(width: 200, height: 200, fit: BoxFit.cover, image!),

          DefaultButtonCustomeColor(
            color: kColorBlue,
            text: "Pilih Gambar Gitar",
            press: () {
              pilihGambar();
            },
          ),
          SizedBox(height: getProportionateScreenHeight(30)),
          DefaultButtonCustomeColor(
            color: kPrimaryColor,
            text: "Submit",
            press: () {
              if (txtNamaGitar.text == '') {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  animType: AnimType.rightSlide,
                  title: 'Peringatan',
                  desc: 'Nama Gitar Tidak Boleh Kosong',
                  btnOkOnPress: () {
                    utilApss.hideLoading(context);
                  },
                ).show();
              } else if (txtTipeGitar.text == '') {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  animType: AnimType.rightSlide,
                  title: 'Peringatan',
                  desc: 'Tipe Gitar Tidak Boleh Kosong',
                  btnOkOnPress: () {
                    utilApss.hideLoading(context);
                  },
                ).show();
              } else if (txtHargaGitar.text == '') {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  animType: AnimType.rightSlide,
                  title: 'Peringatan',
                  desc: 'Harga Gitar Tidak Boleh Kosong',
                  btnOkOnPress: () {
                    utilApss.hideLoading(context);
                  },
                ).show();
              } else if (txtMerekGitar.text == '') {
                AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  animType: AnimType.rightSlide,
                  title: 'Peringatan',
                  desc: 'Merk Gitar Tidak Boleh Kosong',
                  btnOkOnPress: () {
                    utilApss.hideLoading(context);
                  },
                ).show();
              } else {
                editDataGitar(
                  txtNamaGitar.text,
                  txtTipeGitar.text,
                  txtHargaGitar.text,
                  txtMerekGitar.text,
                  image?.path,
                );
              }
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  TextFormField buildNamaGitar() {
    return TextFormField(
      controller: txtNamaGitar,
      keyboardType: TextInputType.text,
      style: mTitleStyle,
      decoration: InputDecoration(
        labelText: 'Nama Gitar',
        hintText: 'Masukkan Nama Gitar',
        labelStyle: TextStyle(
          color: focusNode.hasFocus ? mSubtitleColor : kPrimaryColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: Icon(Icons.add_chart_sharp),
      ),
    );
  }

  TextFormField buildTipeGitar() {
    return TextFormField(
      controller: txtTipeGitar,
      keyboardType: TextInputType.text,
      style: mTitleStyle,
      decoration: InputDecoration(
        labelText: 'Tipe Gitar',
        hintText: 'Masukkan Tipe Gitar',
        labelStyle: TextStyle(
          color: focusNode.hasFocus ? mSubtitleColor : kPrimaryColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: Icon(Icons.add_chart_sharp),
      ),
    );
  }

  TextFormField buildHargaGitar() {
    return TextFormField(
      controller: txtHargaGitar,
      keyboardType: TextInputType.number,
      style: mTitleStyle,
      decoration: InputDecoration(
        labelText: 'Harga Gitar',
        hintText: 'Masukkan Harga Gitar',
        labelStyle: TextStyle(
          color: focusNode.hasFocus ? mSubtitleColor : kPrimaryColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: Icon(Icons.add_chart_sharp),
      ),
    );
  }

  TextFormField buildMerekGitar() {
    return TextFormField(
      controller: txtMerekGitar,
      keyboardType: TextInputType.text,
      style: mTitleStyle,
      decoration: InputDecoration(
        labelText: 'Merek Gitar',
        hintText: 'Masukkan Merek Gitar',
        labelStyle: TextStyle(
          color: focusNode.hasFocus ? mSubtitleColor : kPrimaryColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: Icon(Icons.add_chart_sharp),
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

  void editDataGitar(nama, tipe, harga, merek, gambar) async {
    utilApss.showLoading(context);
    bool status;
    var msg;
    try {
      var formData = FormData.fromMap({
        'nama': nama,
        'tipe': tipe,
        'harga': harga,
        'merk': merek,
        'gambar': image == null ? '' : await MultipartFile.fromFile(gambar),
      });

      response = await dio.put(
        '$editGitar/${EditGitarScreen.dataGitar['_id']}',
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
            Navigator.pushNamed(context, HomeAdminScreen.routeName);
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
