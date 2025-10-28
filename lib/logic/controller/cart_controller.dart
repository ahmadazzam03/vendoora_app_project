import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/model/product_models.dart';

class CartController extends GetxController {
  var productMap = {}.obs;

  //this CartScreen We Will Dependes on key => value
  void addProductToCart(ProductModels productModels) {
    if (productMap.containsKey(productModels)) {
      productMap[productModels] += 1;
    } else {
      productMap[productModels] = 1;
    }
  }

  void removeProductFromCart(ProductModels productModels) {
    if (productMap.containsKey(productModels) &&
        productMap[productModels] == 1) {
      productMap.removeWhere((key, value) => key == productModels);
    } else {
      productMap[productModels] -= 1;
    }
  }

  void removeOneProduct(ProductModels productModels) {
    productMap.removeWhere((key, value) => key == productModels);
  }

  void clearAllProduct() {
    productMap.clear();
  }

  get productSubTotal =>
      productMap.entries.map((e) => e.key.price * e.value).toList();

  get total {
    if (productMap.isEmpty) return "0.00";
    return productMap.entries
        .map((e) => e.key.price * e.value)
        .toList()
        .reduce((value, element) => value + element)
        .toStringAsFixed(2);
  }

  int quantity() {
    if (productMap.isEmpty) {
      return 0;
    } else {
      return productMap.entries
          .map((e) => e.value)
          .toList()
          .reduce((value, element) => value + element);
    }
  }
}
