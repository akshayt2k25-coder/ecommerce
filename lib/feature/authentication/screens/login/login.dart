import 'package:flutter/material.dart';

import 'package:flutter_application_1/feature/authentication/controller/login/login_controller.dart';
import 'package:flutter_application_1/feature/authentication/screens/login/widgets/login_form.dart';
import 'package:flutter_application_1/feature/authentication/screens/login/widgets/login_header.dart';

import 'package:flutter_application_1/utits/constants/sizes.dart';

import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const routName = "/login";
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(USizes.defaultSpace),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ULoginHeader(),
              SizedBox(
                height: USizes.spaceBtwSections,
              ), //formsection
              ULoginForm(),

              // ULoginSocialMedia()
            ],
          ),
        ),
      ),
    );
  }
}
