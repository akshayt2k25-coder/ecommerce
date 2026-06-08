import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/styles/shadow.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/constants/texts.dart';
import 'package:flutter_application_1/utits/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

class UTextFields extends StatelessWidget {
  const UTextFields({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = UHelperFunctions.isDarkMode(context);
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: USizes.md),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(USizes.borderRadiusLg),
          color: isDark ? UColors.dark : UColors.white,
          boxShadow: UShadow.searchBarShadow),
      child: Row(
        children: [
          Icon(
            Iconsax.search_normal,
            color: UColors.darkGrey,
          ),
          SizedBox(
            width: USizes.spaceBtwItems,
          ),
          Text(
            Utexts.searchBarTitle,
            style: Theme.of(context).textTheme.bodyLarge,
          )
        ],
      ),
    );
  }
}
