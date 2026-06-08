import 'package:flutter_application_1/feature/authentication/controller/login/login_controller.dart';
import 'package:flutter_application_1/feature/authentication/screens/login/login.dart';
import 'package:flutter_application_1/feature/shop/controller/product/product_view_controller.dart';
import 'package:flutter_application_1/feature/shop/screens/product/view.dart';
import 'package:get/get.dart';

class Routes {
  static var getPages = [
    GetPage(
        name: LoginScreen.routName,
        page: () => LoginScreen(),
        binding: BindingsBuilder(() => {Get.lazyPut(() => LoginController())})),
    GetPage(
        name: ProductViewScreen.routName,
        page: () => ProductViewScreen(),
        binding: BindingsBuilder(
            () => {Get.lazyPut(() => ProductViewController())})),
  ];
}
