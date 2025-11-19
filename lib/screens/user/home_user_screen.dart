import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/components/user/home_user_component.dart';
import 'package:uasmobile/screens/login/login_screen.dart';

import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class HomeUserScreen extends StatelessWidget {
  static String routeName = "/home_user";
  static var dataUserLogin;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    dataUserLogin = ModalRoute.of(context)!.settings.arguments as Map;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Text(
          'GiBag',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
        leading: Icon(Icons.home, color: mTitleColor),
        actions: [
          GestureDetector(
            onTap: () {},
            child: Icon(Icons.person, color: mTitleColor),
          ),
          SizedBox(width: 10),
        ],
      ),

      body: HomeUserComponent(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.info,
            animType: AnimType.rightSlide,
            title: 'Peringatan',
            desc: 'Yakin Ingin Keluar Dari Aplikasi ? ...',
            btnCancelOnPress: () {},
            btnCancelText: 'Tidak',
            btnOkText: 'Yakin',
            btnOkOnPress: () {
              Navigator.pushNamed(context, LoginScreen.routeName);
            },
          ).show();
        },
        backgroundColor: kColorRedSlow,
        child: Icon(Icons.logout, color: Colors.white),
      ),
    );
  }
}
