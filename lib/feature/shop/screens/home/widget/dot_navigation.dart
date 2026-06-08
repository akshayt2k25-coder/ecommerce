import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/shop/controller/home/home_controller.dart';
import 'package:flutter_application_1/utits/helpers/device_helpers.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnPromoDotNavigation extends StatelessWidget {
  const OnPromoDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = HomeController.instance;

    return Obx(
      () {
        print("Indicator Index: ${controller.currentIndex.value}");
        return AnimatedSmoothIndicator(
          activeIndex: controller.currentIndex.value,
          count: controller.bannersList.length,
          effect: const ExpandingDotsEffect(
            dotHeight: 6.0,
          ),
        );
      },
    );
  }
}
