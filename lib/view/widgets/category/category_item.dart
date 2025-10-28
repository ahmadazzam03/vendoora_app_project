import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/category_controller.dart';
import 'package:test_app/logic/controller/product_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/screens/product_details_screen.dart';
import 'package:test_app/view/widgets/home/card_item_details.dart';

class CategoryItem extends StatelessWidget {
  CategoryItem({super.key, required this.categoryName});

  final controller = Get.find<ProductController>();

  final categoryController = Get.find<CategoryController>();

  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        backgroundColor: Get.isDarkMode ? darkGreyClr : mainColor,
        centerTitle: true,
        title: Text(
          categoryName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      body: Obx(() {
        if (categoryController.isAllCategoryLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: Get.isDarkMode ? pinkClr : mainColor,
            ),
          );
        } else {
          return GridView.builder(
            itemCount: categoryController.categoryList.length,

            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              childAspectRatio: 0.8,
              mainAxisSpacing: 9.0,
              crossAxisSpacing: 6.0,
              maxCrossAxisExtent: 200,
            ),
            itemBuilder: (context, index) {
              return CardItemDetails(
                image: categoryController.categoryList[index].image,
                price: categoryController.categoryList[index].price,
                rating: categoryController.categoryList[index].rating.rate,
                productId: categoryController.categoryList[index].id,
                productModels: categoryController.categoryList[index],
                onTap: () {
                  Get.to(
                    () => ProductDetailsScreen(
                      productModels: categoryController.categoryList[index],
                    ),
                  );
                },
              );
            },
          );
        }
      }),
    );
  }
}
