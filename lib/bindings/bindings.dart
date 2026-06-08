import 'package:flutter_application_1/utits/helpers/network_manager.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

class UBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
  }
}
