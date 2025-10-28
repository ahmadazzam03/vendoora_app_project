import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/product_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/screens/product_details_screen.dart';
import 'package:test_app/view/widgets/home/card_item_details.dart';

class CardItemCategory extends StatelessWidget {
  CardItemCategory({super.key});

  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(
            color: Get.isDarkMode ? pinkClr : mainColor,
          ),
        );
      } else {
        return Expanded(
          child:
              controller.searchList.isEmpty &&
                  controller.serachTextController.text.isNotEmpty
              ? Get.isDarkMode
                    ? Image.asset("assets/images/search_empty_dark.png")
                    : Image.asset("assets/images/search_empry_light.png")
              : GridView.builder(
                  itemCount: controller.searchList.isEmpty
                      ? controller.productList.length
                      : controller.searchList.length,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    childAspectRatio: 0.8,
                    mainAxisSpacing: 9.0,
                    crossAxisSpacing: 6.0,
                    maxCrossAxisExtent: 200,
                  ),
                  itemBuilder: (context, index) {
                    if (controller.searchList.isEmpty) {
                      return CardItemDetails(
                        image: controller.productList[index].image,
                        price: controller.productList[index].price,
                        rating: controller.productList[index].rating.rate,
                        productId: controller.productList[index].id,
                        productModels: controller.productList[index],
                        onTap: () {
                          Get.to(
                            () => ProductDetailsScreen(
                              productModels: controller.productList[index],
                            ),
                          );
                        },
                      );
                    } else {
                      return CardItemDetails(
                        image: controller.searchList[index].image,
                        price: controller.searchList[index].price,
                        rating: controller.searchList[index].rating.rate,
                        productId: controller.searchList[index].id,
                        productModels: controller.searchList[index],
                        onTap: () {
                          Get.to(
                            () => ProductDetailsScreen(
                              productModels: controller.searchList[index],
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
        );
      }
    });
  }
}
