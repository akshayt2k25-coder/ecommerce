import 'package:flutter/material.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';

import 'package:flutter_application_1/utits/helpers/helper_functions.dart';

class ULoginDivider extends StatelessWidget {
  const ULoginDivider({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Row(
      children: [
        Expanded(
            child: Divider(
                indent: 26,
                endIndent: 6,
                thickness: .5,
                color: dark ? UColors.darkGrey : UColors.grey)),
        Text(
          title,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        Expanded(
            child: Divider(
          indent: 6,
          endIndent: 26,
          thickness: .5,
          color: dark ? UColors.darkGrey : UColors.grey,
        )),
      ],
    );
  }
}
