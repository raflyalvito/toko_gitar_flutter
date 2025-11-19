import 'package:flutter/material.dart';
import 'package:uasmobile/components/admin/crud/editGitar/edit_gitar_form.dart';

import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class EditGitarComponent extends StatefulWidget {
  @override
  State<EditGitarComponent> createState() => _EditGitarState();
}

class _EditGitarState extends State<EditGitarComponent> {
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
                SizedBox(height: SizeConfig.screenHeight * 0.04),
                Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Edit Data Gitar", style: mTitleStyle)],
                  ),
                ),
                SizedBox(height: 20),
                FormEditGitar(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
