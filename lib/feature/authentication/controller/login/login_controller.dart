import 'package:flutter/widgets.dart';

import 'package:flutter_application_1/feature/personalization/controller/user_controller.dart';
import 'package:flutter_application_1/feature/shop/screens/home/home_screen.dart';
import 'package:flutter_application_1/utits/constants/keys.dart';
import 'package:flutter_application_1/utits/helpers/network_manager.dart';
import 'package:flutter_application_1/utits/popups/full_screen_loader.dart';
import 'package:flutter_application_1/utits/popups/snack_bar_helpers.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final userController = Get.put(UserController());
  final RxBool isPasswordVisible = false.obs;
  RxBool isRememberMe = false.obs;
  var key = GlobalKey<FormState>();
  final storage = GetStorage();
  @override
  void onInit() {
    emailController.text = storage.read(UKeys.rememberMeEmail) ?? "";
    passwordController.text = storage.read(UKeys.rememberMePassword) ?? "";
    super.onInit();
  }

  Future<void> loginToYourAccount() async {
    try {
      UFullScreenLoader.openLoadingDialog("Loading");
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        UFullScreenLoader.stopLoading();
        USnackBarHelpers.warningSnackBar(title: "No Internet Connection");
        return;
      } else {
        if (!key.currentState!.validate()) {
          UFullScreenLoader.stopLoading();
          return;
        }
        if (isRememberMe.value) {
          storage.write(UKeys.rememberMeEmail, emailController.text.trim());
          storage.write(
              UKeys.rememberMePassword, passwordController.text.trim());
        }

        UFullScreenLoader.stopLoading();
        Get.to(HomeScreen());
      }
    } catch (e) {
      UFullScreenLoader.stopLoading();
      USnackBarHelpers.errorSnackBar(title: "Error", message: e.toString());
    }
  }
}
