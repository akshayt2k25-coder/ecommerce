import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/inage/round_image.dart';

import 'package:flutter_application_1/feature/shop/controller/home/home_controller.dart';
import 'package:flutter_application_1/feature/shop/screens/home/home_screen.dart';
import 'package:flutter_application_1/feature/shop/screens/home/widget/dot_navigation.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';

class UPromoSlider extends StatelessWidget {
  final List<String> banners;
  const UPromoSlider({
    super.key,
    required this.banners,
  });

  @override
  Widget build(BuildContext context) {
    final _controller = HomeController.instance;
    return Column(
      children: [
        CarouselSlider(
            carouselController: _controller.carousalController,
            items: banners
                .map((element) => URoundedImage(imageUrl: element))
                .toList(),
            options: CarouselOptions(
                viewportFraction: 1.0,
                onPageChanged: (int index, reason) {
                  print("nsnnns$index");
                  _controller.onPageChanged(index);
                })),
        SizedBox(
          height: USizes.spaceBtwItems,
        ),
        OnPromoDotNavigation()
      ],
    );
  }
}
