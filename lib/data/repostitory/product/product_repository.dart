import 'package:flutter/material.dart';
import 'package:flutter_application_1/feature/shop/model/product_model.dart';
import 'package:flutter_application_1/utits/constants/app_url.dart';
import 'package:flutter_application_1/utits/helpers/api_base_helpers.dart';

class ProductRepository {
  final ApiBaseHelper _api = ApiBaseHelper();
  Future<List<ProductModel>> getProductList() async {
    List<ProductModel> dataLIst = [];
    try {
      final response = await _api.get(AppUrls.productApi, headers: {});
      print("the response$response");
      return (response as List).map((e) => ProductModel.fromJson(e)).toList();
      ;
    } catch (e) {
      debugPrint("the error ishere$e");
      rethrow;
    }
  }
}
