import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/components/admin/home_admin_component.dart';
import 'package:uasmobile/screens/admin/crud/input_gitar_screen.dart';
import 'package:uasmobile/screens/login/login_screen.dart';
import 'package:uasmobile/utils/constans.dart';

class HomeAdminScreen extends StatelessWidget {
  static var routeName = '/home_admin_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'GIBag',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        leading: Icon(Icons.home, color: mTitleColor),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, InputGitarScreen.routeName);
            },
            child: Row(
              children: [
                Icon(Icons.add, color: mTitleColor),
                Text(
                  'Input Data',
                  style: TextStyle(
                    color: mTitleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: HomeAdminComponent(),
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
