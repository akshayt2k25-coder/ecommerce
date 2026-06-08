import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/button/elevated_button.dart';
import 'package:flutter_application_1/feature/authentication/controller/login/login_controller.dart';

import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/constants/texts.dart';
import 'package:flutter_application_1/utits/validators/validation.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ULoginForm extends StatelessWidget {
  const ULoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = LoginController.instance;
    ;
    return Form(
      key: controller.key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: controller.emailController,
            validator: (value) => UValidator.validateEmail(value),
            decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: Utexts.email),
          ),
          SizedBox(
            height: USizes.spaceBtwInputFields,
          ), //
          Obx(
            () => TextFormField(
              controller: controller.passwordController,
              obscureText: controller.isPasswordVisible.value,
              validator: (value) =>
                  UValidator.validateEmptyText("Password", value),
              decoration: InputDecoration(
                  prefixIcon: Icon(Iconsax.direct_right),
                  labelText: Utexts.password,
                  suffixIcon: IconButton(
                      onPressed: () => controller.isPasswordVisible.toggle(),
                      icon: Icon(controller.isPasswordVisible.value
                          ? Iconsax.eye
                          : Iconsax.eye_slash))),
            ),
          ),
          SizedBox(
            height: USizes.spaceBtwInputFields / 2,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Obx(() => Checkbox(
                      value: controller.isRememberMe.value,
                      onChanged: (value) =>
                          {controller.isRememberMe.toggle()})),
                  Text(Utexts.rememberMe)
                ],
              ),
              TextButton(
                  onPressed: () {},
                  //  Get.to(ForgotPasswordScreen()),
                  child: Text(Utexts.forgetPassword)),
            ],
          ),
          SizedBox(
            height: USizes.spaceBtwSections,
          ), //
          UElevatedButton(
              child: Text(Utexts.signIn),
              onPress: controller.loginToYourAccount),
          SizedBox(
            height: USizes.spaceBtwItems / 2,
          ), //

          //checkboxandforgotpasswordsection
        ],
      ),
    );
  }
}
