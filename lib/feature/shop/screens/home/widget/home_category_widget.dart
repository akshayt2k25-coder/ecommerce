import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/custom_shapes/circular_container.dart';
import 'package:flutter_application_1/common_widgets/widgets/inage_text/vertical_image_text.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/constants/texts.dart';
import 'package:iconsax/iconsax.dart';

class UHomeCategory extends StatelessWidget {
  const UHomeCategory({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: USizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Utexts.popularCategories,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(color: UColors.white),
          ),
          SizedBox(
            height: USizes.spaceBtwItems / 2,
          ),
          SizedBox(
            height: 100,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(
                width: USizes.spaceBtwItems,
              ),
              scrollDirection: Axis.horizontal,
              itemCount: 8,
              itemBuilder: (context, index) {
                return UVerticalImageText(
                  image: "",
                  onTap: () {},
                  textColor: UColors.white,
                  title: "Akshay T",
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
