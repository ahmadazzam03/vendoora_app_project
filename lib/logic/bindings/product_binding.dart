import 'package:get/get.dart';
import 'package:test_app/logic/controller/cart_controller.dart';
import 'package:test_app/logic/controller/category_controller.dart';
import 'package:test_app/logic/controller/product_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductController());
    Get.lazyPut<CartController>(() => CartController());
    Get.put(CategoryController());
  }
}
