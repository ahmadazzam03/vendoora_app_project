import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:test_app/model/category_model.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/utils/my_string.dart';

class CategoryServices {
  static Dio dio = Dio();

  static Future<List<String>> getCategory() async {
    Response response = await dio.get('$baseUrl/products/categories');

    if (response.statusCode == 200) {
      var jsonData = response.data;
      return categoryModelsFromJson(jsonEncode(jsonData));
    } else {
      return throw Exception('Error In Loading Data');
    }
  }
}

class AllCategoryService {
  static Dio dio = Dio();

  static Future<List<ProductModels>> getAllCategory(String categoryName) async {
    Response response = await dio.get(
      '$baseUrl/products/category/$categoryName',
    );

    if (response.statusCode == 200) {
      var jsonData = response.data;
      return productModelsFromJson(jsonEncode(jsonData));
    } else {
      return throw Exception('Error In Loading Data');
    }
  }
}
