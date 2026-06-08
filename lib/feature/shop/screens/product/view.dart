import 'package:flutter/material.dart';
import 'package:flutter_application_1/common_widgets/widgets/button/elevated_button.dart';
import 'package:flutter_application_1/feature/shop/controller/product/product_view_controller.dart';
import 'package:flutter_application_1/utits/constants/sizes.dart';
import 'package:flutter_application_1/utits/helpers/helper_functions.dart';
import 'package:get/get.dart';

class ProductViewScreen extends StatelessWidget {
  ProductViewScreen({super.key});

  static const routName = "/productview";
  final _controller = Get.put(ProductViewController());

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: UElevatedButton(
            child: Text("Add To Cart"),
            onPress: () {},
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: USizes.spaceBtwItems),

              Obx(() {
                return Image.network(
                  _controller.productDetails.value.image ?? "",
                  height: MediaQuery.of(context).size.height * 0.35,
                  width: double.infinity,
                  fit: BoxFit.contain,
                );
              }),

              SizedBox(height: USizes.spaceBtwItems),

              Obx(() {
                return Text(
                  _controller.productDetails.value.title ?? "",
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              }),

              SizedBox(height: USizes.spaceBtwItems),

              Obx(() {
                return Text(
                  _controller.productDetails.value.description ?? "",
                  style: Theme.of(context).textTheme.bodySmall,
                );
              }),

              SizedBox(height: USizes.spaceBtwItems),

              Obx(() {
                return Row(
                  children: [
                    const Text(
                      "Stock : ",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _controller.productDetails.value.rating?.count
                              .toString() ??
                          "",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ],
                );
              }),

              SizedBox(height: USizes.spaceBtwItems),

              Row(
                children: [
                  IconButton(
                    onPressed: _controller.decrement,
                    icon: const Icon(Icons.remove),
                  ),
                  Obx(() {
                    return Text(
                      _controller.count.value.toString(),
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }),
                  IconButton(
                    onPressed: _controller.increment,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),

              // Extra space so content isn't hidden behind button
              SizedBox(height: USizes.spaceBtwItems),
            ],
          ),
        ),
      ),
    );
  }
}
