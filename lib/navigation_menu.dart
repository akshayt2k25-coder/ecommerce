import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/shop/screens/home/home_screen.dart';
import 'package:flutter_application_1/utits/constants/colors.dart';
import 'package:flutter_application_1/utits/helpers/device_helpers.dart';
import 'package:flutter_application_1/utits/helpers/helper_functions.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = UHelperFunctions.isDarkMode(context);
    final _controller = Get.put(NavigationMenuController());
    return Scaffold(
      body: Obx(() => _controller.screens[_controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          elevation: 0,
          onDestinationSelected: (value) =>
              _controller.currentIndex.value = value,
          backgroundColor: isDark ? UColors.black : UColors.white,
          indicatorColor: isDark
              ? UColors.light.withOpacity(.1)
              : UColors.black.withOpacity(.1),
          selectedIndex: _controller.currentIndex.value,
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
            NavigationDestination(icon: Icon(Iconsax.shop), label: "Store"),
            NavigationDestination(
                icon: Icon(Iconsax.heart), label: "WhishList"),
            NavigationDestination(icon: Icon(Iconsax.user), label: "Profile")
          ],
        ),
      ),
    );
  }
}

class NavigationMenuController extends GetxController {
  RxInt currentIndex = 0.obs;
  List<Widget> screens = [
    HomeScreen(),
    Container(
      color: Colors.yellow,
    ),
    Container(
      color: Colors.blue,
    ),
    Container(
      color: Colors.green,
    )
  ];
}
