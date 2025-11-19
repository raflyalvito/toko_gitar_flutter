import 'package:flutter/material.dart';
import 'package:simple_shadow/simple_shadow.dart';
import 'package:uasmobile/components/login/login_form.dart';
import 'package:uasmobile/size_config.dart';
import 'package:uasmobile/utils/constans.dart';

class LoginComponent extends StatefulWidget {
  @override
  State<LoginComponent> createState() => _LoginComponentState();
}

class _LoginComponentState extends State<LoginComponent> {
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

                SimpleShadow(
                  child: Image.asset(
                    "assets/images/guitar.png",
                    height: 150,
                    width: 202,
                  ),
                  opacity: 0.5,
                  color: kSecondaryColor,
                  offset: Offset(5, 5),
                  sigma: 2,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Login !", style: mTitleStyle)],
                  ),
                ),
                SizedBox(height: 20),
                SignInForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
