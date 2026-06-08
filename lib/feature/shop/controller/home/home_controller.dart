import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/repostitory/product/product_repository.dart';
import 'package:flutter_application_1/feature/shop/model/product_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class HomeController extends GetxController {
  static HomeController get instance => Get.find();
  final ProductRepository _repository = ProductRepository();
  final storage = GetStorage();
  //variable
  var productList = <ProductModel>[].obs;
  final carousalController = CarouselSliderController();
  RxInt currentIndex = 0.obs;
  var isLoading = false.obs;
  final RxList<int> favoriteIds = <int>[].obs;
  List<String> bannersList = [
    "https://static.vecteezy.com/system/resources/thumbnails/042/518/564/small_2x/ai-generated-stylish-young-man-with-modern-hairstyle-wearing-a-beige-trench-coat-over-black-attire-posing-on-a-gray-gradient-background-ideal-for-fashion-themes-and-autumn-sales-photo.jpg",
    "https://static.vecteezy.com/system/resources/thumbnails/042/518/564/small_2x/ai-generated-stylish-young-man-with-modern-hairstyle-wearing-a-beige-trench-coat-over-black-attire-posing-on-a-gray-gradient-background-ideal-for-fashion-themes-and-autumn-sales-photo.jpg",
    "https://static.vecteezy.com/system/resources/thumbnails/042/518/564/small_2x/ai-generated-stylish-young-man-with-modern-hairstyle-wearing-a-beige-trench-coat-over-black-attire-posing-on-a-gray-gradient-background-ideal-for-fashion-themes-and-autumn-sales-photo.jpg",
    "https://static.vecteezy.com/system/resources/thumbnails/042/518/564/small_2x/ai-generated-stylish-young-man-with-modern-hairstyle-wearing-a-beige-trench-coat-over-black-attire-posing-on-a-gray-gradient-background-ideal-for-fashion-themes-and-autumn-sales-photo.jpg",
  ];
  void onPageChanged(int index) {
    print("aaaato$index");
    currentIndex.value = index;
    print("the index value cahnged to${currentIndex.value}");
  }

  bool isFavorite(int productId) {
    return favoriteIds.contains(productId);
  }

  void toggleFavorite(int productId) {
    if (favoriteIds.contains(productId)) {
      favoriteIds.remove(productId);
    } else {
      favoriteIds.add(productId);
    }

    storage.write('favorites', favoriteIds.toList());
  }

  @override
  void onInit() {
    getProducts();
    favoriteIds.assignAll(
      List<int>.from(storage.read('favorites') ?? []),
    );
    super.onInit();
  }

  Future<void> getProducts() async {
    try {
      isLoading(true);
      var response = await _repository.getProductList();
      if (response != null) {
        productList.value = response;
      } else {
        productList.value = [];
      }
    } catch (e) {
    } finally {
      isLoading(false);
    }
  }
}
