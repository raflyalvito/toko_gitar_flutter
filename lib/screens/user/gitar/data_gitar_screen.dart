import 'package:flutter/material.dart';
import 'package:uasmobile/components/user/gitar/gitar_component.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class DataGitarScreen extends StatelessWidget {
  static var routeName = '/list_gitar_user_screen';

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Daftar Gitar',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: GitarComponent(),
    );
  }
}
