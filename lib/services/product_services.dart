import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/utils/my_string.dart';

class ProductServices {
  static Dio dio = Dio();

  static Future<List<ProductModels>> getProduct() async {
    Response response = await dio.get('$baseUrl/products');

    if (response.statusCode == 200) {
      var jsonData = response.data;
      return productModelsFromJson(jsonEncode(jsonData));
    } else {
      return throw Exception('Error In Loading Data');
    }
  }
}
