import 'package:flutter/material.dart';
import 'package:uasmobile/components/login/login_component.dart';
import 'package:uasmobile/size_config.dart';

class LoginScreen extends StatelessWidget {
  static String routeName = "/sign_in";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: LoginComponent(),
    );
  }
}
