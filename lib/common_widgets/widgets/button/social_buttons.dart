import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/authentication/controller/login/login_controller.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/constants/images.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:get/get.dart';

class ULoginSocialMedia extends StatelessWidget {
  const ULoginSocialMedia({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildButton(UImages.googleIcon, () {}),
        SizedBox(
          width: 10,
        ),
        buildButton(UImages.facebookIcon, () {}),
      ],
    );
  }

  Container buildButton(String image, VoidCallback ontap) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: UColors.grey),
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(
          onPressed: () {},
          icon: Image.asset(
            image,
            height: USizes.iconMd,
            width: USizes.iconMd,
          )),
    );
  }
}
