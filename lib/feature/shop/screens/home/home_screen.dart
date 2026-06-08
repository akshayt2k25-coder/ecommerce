import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:flutter_application_1/common_widgets/widgets/product/product_card_vertical.dart';
import 'package:flutter_application_1/common_widgets/widgets/text/section_heading.dart';
import 'package:flutter_application_1/common_widgets/widgets/text_fields/search_bar.dart';

import 'package:flutter_application_1/feature/shop/controller/home/home_controller.dart';
import 'package:flutter_application_1/feature/shop/screens/home/widget/home_category_widget.dart';
import 'package:flutter_application_1/feature/shop/screens/home/widget/primary_header_sec.dart';
import 'package:flutter_application_1/feature/shop/screens/home/widget/promo_slider.dart';
import 'package:flutter_application_1/feature/shop/screens/home/widget/uhome_appbar.dart';
import 'package:flutter_application_1/feature/shop/screens/product/view.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';

import 'package:flutter_application_1/utits/helpers/helper_functions.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = UHelperFunctions.isDarkMode(context);
    final _controller = Get.put(HomeController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: USizes.PrimaryHeaderHeight + 10,
                ),
                UPrimaryHeaderContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UHomeAppBAr(isDark: isDark),
                      SizedBox(
                        height: USizes.spaceBtwSections,
                      ),
                      UHomeCategory(),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: USizes.spaceBtwSections,
                  right: USizes.spaceBtwSections,
                  child: UTextFields(),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(USizes.defaultSpace),
              child: Column(
                children: [
                  UPromoSlider(banners: _controller.bannersList),
                  SizedBox(
                    height: USizes.spaceBtwSections,
                  ),
                  USectionHeading(
                    title: 'Popular Product',
                    onPressed: () {},
                  ),
                  SizedBox(
                    height: USizes.spaceBtwSections,
                  ),
                  Obx(() {
                    if (_controller.isLoading.value) {
                      return const SizedBox(
                        height: 500,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    return Container(
                      height: 500,
                      padding: const EdgeInsets.all(8.0),
                      child: GridView.builder(
                        padding: const EdgeInsets.all(10),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.5,
                        ),
                        itemCount: _controller.productList.length,
                        itemBuilder: (context, index) {
                          final data = _controller.productList[index];

                          return UProductCardVertical(
                            description: "",
                            id: data.id ?? 0,
                            onpress: () {
                              Get.toNamed(
                                ProductViewScreen.routName,
                                arguments: {"product": data},
                              );
                            },
                            image: data.image ?? "",
                            title: data.title ?? "",
                          );
                        },
                      ),
                    );
                  })
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UCustomeRoundEdges extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);

    // First curve
    Offset firstPointCurve1 = Offset(40, size.height);
    Offset secondPointCurve1 = Offset(size.width / 2, size.height);

    path.quadraticBezierTo(
      firstPointCurve1.dx,
      firstPointCurve1.dy,
      secondPointCurve1.dx,
      secondPointCurve1.dy,
    );

    // Second curve
    Offset firstPointCurve2 = Offset(size.width - 40, size.height);
    Offset secondPointCurve2 = Offset(size.width, size.height - 40);

    path.quadraticBezierTo(
      firstPointCurve2.dx,
      firstPointCurve2.dy,
      secondPointCurve2.dx,
      secondPointCurve2.dy,
    );

    // Right side to top
    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}
