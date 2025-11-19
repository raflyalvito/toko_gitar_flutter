import 'package:flutter/material.dart';
import 'package:uasmobile/components/admin/crud/inputGitar/input_gitar_form.dart';

import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class InputGitarComponent extends StatefulWidget {
  @override
  State<InputGitarComponent> createState() => _InputGitarState();
}

class _InputGitarState extends State<InputGitarComponent> {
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
                    children: [Text("Input Data Gitar", style: mTitleStyle)],
                  ),
                ),
                SizedBox(height: 20),
                FormInputGitar(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
