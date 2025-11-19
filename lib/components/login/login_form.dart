import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uasmobile/api/config_api.dart';
import 'package:uasmobile/components/custom_surfix_icon.dart';
import 'package:uasmobile/components/default_button_custom_color.dart';
import 'package:uasmobile/screens/admin/home_admin_screen.dart';
import 'package:uasmobile/screens/user/home_user_screen.dart';
import 'package:uasmobile/screens/register/registrasi_screen.dart';
import 'package:uasmobile/utils/constans.dart';
import 'package:uasmobile/size_config.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class SignInForm extends StatefulWidget {
  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  String? username;
  String? password;
  bool? remember = false;

  TextEditingController txtUserName = TextEditingController(),
      txtPassword = TextEditingController();

  FocusNode focusNode = FocusNode();

  Response? response;
  var dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildUserName(),
          SizedBox(height: getProportionateScreenHeight(30)),
          buildPassword(),
          SizedBox(height: getProportionateScreenHeight(30)),
          Row(
            children: [
              Checkbox(
                value: remember,
                onChanged: (value) {
                  setState(() {
                    remember = value;
                  });
                },
              ),
              Text("Tetap masuk"),
              Spacer(),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'Lupa Password',
                  style: TextStyle(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
          DefaultButtonCustomeColor(
            color: kPrimaryColor,
            text: "Masuk",
            press: () {
              if (_formKey.currentState!.validate()) {
                prosesLogin(txtUserName.text, txtPassword.text);
              }
            },
          ),
          SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, RegisterScreen.routeName);
            },
            child: Text(
              'Belum punya akun? Daftar Disini',
              style: TextStyle(decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }

  TextFormField buildUserName() {
    return TextFormField(
      controller: txtUserName,
      keyboardType: TextInputType.text,
      style: mTitleStyle,
      decoration: InputDecoration(
        labelText: 'Username',
        hintText: 'Masukkan Username',
        labelStyle: TextStyle(
          color: focusNode.hasFocus ? mSubtitleColor : kPrimaryColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: CustomSurffixIcon(svgIcon: "assets/icons/User.svg"),
      ),
      validator: (String? value) {
        if (value == null || value.isEmpty) {
          return 'Username tidak boleh kosong';
        }
        return null;
      },
    );
  }

  TextFormField buildPassword() {
    return TextFormField(
      controller: txtPassword,
      obscureText: true,
      style: mTitleStyle,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: 'Masukkan password',
        labelStyle: TextStyle(
          color: focusNode.hasFocus ? mSubtitleColor : kPrimaryColor,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        suffixIcon: CustomSurffixIcon(svgIcon: "assets/icons/Lock.svg"),
      ),
      validator: (String? value) {
        if (value == null || value.isEmpty) {
          return 'Password tidak boleh kosong';
        }
        return null;
      },
    );
  }

  void prosesLogin(userName, password) async {
    utilApss.showLoading(context);

    bool status;
    var dataUser;
    var msg;
    try {
      response = await dio.post(
        urlLogin,
        data: {'username': userName, 'password': password},
      );

      status = response!.data['sukses'];
      msg = response!.data['msg'];
      if (status) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.rightSlide,
          title: 'Peringatan',
          desc: 'Berhasil Login',
          btnOkOnPress: () {
            utilApss.hideLoading(context);
            dataUser = response!.data['data'];
            if (dataUser['role'] == 1) {
              //print('lempar ke halaman user biasa');
              Navigator.pushNamed(
                context,
                HomeUserScreen.routeName,
                arguments: dataUser,
              );
            } else if (dataUser['role'] == 2) {
              Navigator.pushNamed(context, HomeAdminScreen.routeName);
              //print('lempar ke halaman admin');
            } else {
              print('halaman tidak tersedia');
            }
          },
        ).show();
      } else {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: 'Peringatan',
          desc: 'Gagal Login => $msg',
          btnOkOnPress: () {
            utilApss.hideLoading(context);
          },
        ).show();
      }
    } catch (e) {
      utilApss.hideLoading(context);
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: 'Peringatan',
        desc: 'Terjadi Kesalahan Pada Server',
        btnOkOnPress: () {
          print(e);
          utilApss.hideLoading(context);
        },
      ).show();
    }
  }
}
