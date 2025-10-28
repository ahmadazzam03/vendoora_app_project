import 'package:get/get.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/services/category_services.dart';

class CategoryController extends GetxController {
  var categoryNameList = <String>[].obs;
  var categoryList = <ProductModels>[].obs;

  var isCategoryLoading = false.obs;
  var isAllCategoryLoading = false.obs;

  // لعرض الصور في صفحة الفئات

  List<String> imageCategory = [
    "assets/images/istockphoto-1464561980-612x612.jpg",
    "assets/images/istockphoto-489814272-612x612.jpg",
    "assets/images/360_F_224869519_aRaeLneqALfPNBzg0xxMZXghtvBXkfIA.jpg",
    "assets/images/women-formal-1.png",
  ];

  @override
  void onInit() {
    super.onInit();
    getCategorys();
  }

  // هنا لعرض الفئات في categoryScreen

  void getCategorys() async {
    var categoryName = await CategoryServices.getCategory();

    try {
      isCategoryLoading(true);
      if (categoryName.isNotEmpty) {
        categoryNameList.addAll(categoryName);
      }
    } finally {
      isCategoryLoading(false);
    }
  }

  // هنا عند الضفط على اي فئة يظهر المعومات التي تخصها

  getAllCategorys(String categoryName) async {
    isAllCategoryLoading(true);
    categoryList.value = await AllCategoryService.getAllCategory(categoryName);
    isAllCategoryLoading(false);
  }

  getCategoryIndex(int index) async {
    var categoryAllName = await getAllCategorys(categoryNameList[index]);

    if (categoryAllName != null) {
      categoryList.value = categoryAllName;
    }
  }
}
