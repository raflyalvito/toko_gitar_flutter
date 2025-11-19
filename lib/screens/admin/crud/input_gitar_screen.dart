import 'package:flutter/material.dart';
import 'package:uasmobile/components/admin/crud/inputGitar/input_gitar_component.dart';
import 'package:uasmobile/utils/constans.dart';

class InputGitarScreen extends StatelessWidget {
  static var routeName = '/input_gitar_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Input Data Gitar',
          style: TextStyle(color: mTitleColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: InputGitarComponent(),
    );
  }
}
