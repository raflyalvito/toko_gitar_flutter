import 'package:flutter/material.dart';
import 'package:uasmobile/components/register/registrasi_form.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class RegisterComponent extends StatefulWidget {
  @override
  State<RegisterComponent> createState() => _RegisterComponentState();
}

class _RegisterComponentState extends State<RegisterComponent> {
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: SizeConfig.screenHeight * 0.04),
                Text("Registrasi", style: headingStyle),
                SizedBox(height: 30),
                SignUpForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
