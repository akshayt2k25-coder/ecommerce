import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/app_bar/app_bar.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/constants/texts.dart';
import 'package:iconsax/iconsax.dart';

class UHomeAppBAr extends StatelessWidget {
  const UHomeAppBAr({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return UAppBAr(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Utexts.homeAppBarTitle,
            style: Theme.of(context)
                .textTheme
                .labelMedium!
                .apply(color: UColors.grey),
          ),
          Text(
            Utexts.homeAppBarSubTitle,
            style: Theme.of(context)
                .textTheme
                .headlineMedium!
                .apply(color: UColors.white),
          )
        ],
      ),
      action: [
        Stack(
          children: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Iconsax.shopping_bag,
                  color: UColors.light,
                )),
            Positioned(
              right: 4,
              child: Container(
                height: 18,
                width: 18,
                decoration: BoxDecoration(
                    color: isDark ? UColors.light : UColors.black,
                    shape: BoxShape.circle),
                child: Center(
                  child: Text(
                    "2",
                    style: Theme.of(context).textTheme.labelLarge!.apply(
                        fontSizeFactor: .8,
                        color: isDark ? UColors.dark : UColors.light),
                  ),
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}
