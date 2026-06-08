import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/custom_shapes/rounded_container.dart';
import 'package:flutter_application_1/common_widgets/widgets/icons/circular_icons.dart';
import 'package:flutter_application_1/common_widgets/widgets/inage/round_image.dart';
import 'package:flutter_application_1/common_widgets/widgets/text/product_title_text.dart';
import 'package:flutter_application_1/feature/shop/controller/home/home_controller.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/helpers/helper_functions.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';

class UProductCardVertical extends StatelessWidget {
  final String title, image, description;
  final int id;
  final Function onpress;
  const UProductCardVertical({
    super.key,
    required this.title,
    required this.image,
    required this.description,
    required this.onpress,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;
    final dark = UHelperFunctions.isDarkMode(context);
    return InkWell(
      onTap: () {
        // onpress();
      },
      child: Container(
          // width: 100,
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                    color: UColors.dark.withValues(alpha: .1),
                    blurRadius: 50,
                    spreadRadius: 7,
                    offset: Offset(
                      0,
                      7,
                    ))
              ],
              color: dark ? UColors.darkGrey : UColors.white,
              borderRadius: BorderRadius.circular(USizes.productImageRadius)),
          child: Column(
            children: [
              URoundedContainer(
                padding: EdgeInsets.all(USizes.sm),
                backgroundColor: dark ? UColors.dark : UColors.white,
                child: Stack(
                  children: [
                    URoundedImage(
                      width: 200,
                      height: 200,
                      imageUrl: image,
                      onPressed: () {
                        onpress();
                      },
                    ),
                    Positioned(
                      top: 8,
                      child: URoundedContainer(
                        radius: USizes.sm,
                        backgroundColor: UColors.yellow.withValues(alpha: .8),
                        padding: EdgeInsets.symmetric(
                            horizontal: USizes.sm, vertical: USizes.xs),
                        child: Text(
                          "20%",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .apply(color: UColors.black),
                        ),
                      ),
                    ),
                    Positioned(
                        right: 0,
                        top: 0,
                        child: Obx(() {
                          return UCircularIcon(
                            icon: controller.isFavorite(id)
                                ? Iconsax.heart5
                                : Iconsax.heart5,
                            color: controller.isFavorite(id)
                                ? Colors.red
                                : Colors.white,
                            onPressed: () {
                              controller.toggleFavorite(id);
                            },
                          );
                        }))
                  ],
                ),
              ),
              // SizedBox(
              //   height: USizes.spaceBtwItems / 2,
              // ),
              UProductTitleText(
                title: title,
                smallSize: true,
              ),
              SizedBox(
                height: USizes.spaceBtwItems / 2,
              ),
              Text(
                "Beta",
                style: Theme.of(context).textTheme.labelMedium,
                maxLines: 1,
              ),
              Icon(
                Iconsax.verify2,
                color: UColors.primary,
                size: USizes.iconSm,
              )
            ],
          )),
    );
  }
}
