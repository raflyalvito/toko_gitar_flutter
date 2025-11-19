import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/api/config_api.dart';
import 'package:uasmobile/screens/admin/crud/edit_gitar_screen.dart';
import 'package:uasmobile/screens/admin/home_admin_screen.dart';

import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class HomeAdminComponent extends StatefulWidget {
  @override
  State<HomeAdminComponent> createState() => _HomeAdminState();
}

class _HomeAdminState extends State<HomeAdminComponent> {
  Response? response;
  var dio = Dio();
  var dataGitar;

  @override
  void initState() {
    super.initState();

    // Tunggu sampai frame pertama selesai dirender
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
              children: [
                SizedBox(height: getProportionateScreenHeight(20)),
                Container(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: dataGitar == null ? 0 : dataGitar.length,
                    itemBuilder: (BuildContext context, int index) {
                      return cardDataGitar(dataGitar[index]);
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

  Widget cardDataGitar(data) {
    return Card(
      elevation: 10.0,
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      child: Container(
        decoration: BoxDecoration(color: Color.fromARGB(255, 255, 255, 255)),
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
          subtitle: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    EditGitarScreen.routeName,
                    arguments: data,
                  );
                },
                child: Row(
                  children: [
                    Icon(Icons.edit, color: kColorYellow),
                    SizedBox(width: 5),
                    Text(
                      'Edit',
                      style: TextStyle(
                        color: mTitleColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  AwesomeDialog(
                    context: context,
                    dialogType: DialogType.error,
                    animType: AnimType.rightSlide,
                    title: 'Peringatan',
                    desc: 'Yakin Ingin Menghapus ${data['nama']} ?....',
                    btnCancelOnPress: () {},
                    btnOkOnPress: () {
                      hapusDataGitar('${data['_id']}');
                    },
                  ).show();
                },
                child: Row(
                  children: [
                    Icon(Icons.delete, color: kColorRedSlow),
                    SizedBox(width: 5),
                    Text(
                      'Hapus',
                      style: TextStyle(
                        color: mTitleColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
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

  void hapusDataGitar(id) async {
    utilApss.showLoading(context);
    bool status;
    var msg;
    try {
      response = await dio.delete('$hapusGitar/$id');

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
