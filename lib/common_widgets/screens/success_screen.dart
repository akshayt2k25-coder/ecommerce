import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/button/elevated_button.dart';
import 'package:flutter_application_1/utits/constants/images.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/constants/texts.dart';
import 'package:flutter_application_1/utits/helpers/device_helpers.dart';
import 'package:get/get.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen(
      {super.key,
      required this.title,
      required this.subTitle,
      required this.image,
      required this.onTap});
  final String title, subTitle, image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(USizes.defaultSpace),
          child: Column(
            children: [
              Image.asset(image,
                  height: UDeviceHelper.getScreenHeight(context) * .4),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(
                height: USizes.spaceBtwItems,
              ),
              Text(
                subTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: USizes.spaceBtwSections,
              ),
              UElevatedButton(
                  child: Text(Utexts.uContinue),
                  onPress: () {
                    onTap();
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
