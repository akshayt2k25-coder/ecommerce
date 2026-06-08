import 'package:flutter_application_1/feature/shop/model/product_model.dart';
import 'package:get/get.dart';

class ProductViewController extends GetxController {
  var productDetails = ProductModel().obs;
  var count = 0.obs;
  @override
  void onInit() {
    _getArguments();
    super.onInit();
  }

  void _getArguments() {
    print("calling");
    if (Get.arguments != null) {
      productDetails.value = Get.arguments["product"];
    }
  }

  decrement() {
    if (count.value > 1) {
      count.value = count.value - 1;
    }
  }

  increment() {
    if (productDetails.value.rating!.count != count.value) {
      count.value = count.value + 1;
    }
  }
}
