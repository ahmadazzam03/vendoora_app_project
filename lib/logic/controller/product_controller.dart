import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/services/product_services.dart';

//Dont Forget To Add ProductController To Bindings
class ProductController extends GetxController {
  var productList = <ProductModels>[].obs;
  var favProductList = <ProductModels>[].obs;
  RxBool isLoading = true.obs;

  var storage = GetStorage();

  //Logic For Search
  // --------------

  var searchList = <ProductModels>[].obs;
  TextEditingController serachTextController = TextEditingController();

  // --------------

  @override
  void onInit() {
    super.onInit();

    List? storedShoppings = storage.read<List>('isFavList');
    if (storedShoppings != null) {
      favProductList = storedShoppings
          .map((e) => ProductModels.fromJson(e))
          .toList()
          .obs;
    }

    getProducts();
  }

  void getProducts() async {
    isLoading(true);
    var products = await ProductServices.getProduct();
    try {
      if (products.isNotEmpty) {
        productList.addAll(products);
      }
    } finally {
      isLoading.value = false;
    }
  }

  //Logic for favorites screen

  void managFavorites(int productId) async {
    var existingIndex = favProductList.indexWhere(
      (element) => element.id == productId,
    );

    if (existingIndex >= 0) {
      favProductList.removeAt(existingIndex);
      await storage.remove('isFavList');
    } else {
      favProductList.add(
        productList.firstWhere((element) => element.id == productId),
      );
      await storage.write('isFavList', favProductList);
    }
  }

  bool isFavorites(int productId) {
    return favProductList.any((element) => element.id == productId);
  }

  // Logic Bar Search  -------------------

  void addSearchToList(String searchName) {
    searchName = searchName.toLowerCase();

    searchList.value = productList.where((search) {
      var searchTitle = search.title.toLowerCase();
      var searchPrice = search.price.toString().toLowerCase();

      return searchTitle.contains(searchName) ||
          searchPrice.toString().contains(searchName);
    }).toList();

    update();
  }

  void clearSearch() {
    serachTextController.clear();
    addSearchToList("");
  }
}
