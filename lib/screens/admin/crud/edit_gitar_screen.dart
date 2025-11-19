import 'package:flutter/material.dart';
import 'package:uasmobile/components/admin/crud/editGitar/edit_gitar_component.dart';
import 'package:uasmobile/size_config.dart';

import 'package:uasmobile/utils/constans.dart';

class EditGitarScreen extends StatelessWidget {
  static var routeName = '/edit_gitar_screen';
  static var dataGitar;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    dataGitar = ModalRoute.of(context)!.settings.arguments as Map;
    //print(dataGitar);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Edit Data Gitar',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: EditGitarComponent(),
    );
  }
}
