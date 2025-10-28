import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/category_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/category/category_item.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});

  final controller = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isCategoryLoading.value) {
        return Center(
          child: CircularProgressIndicator(
            color: Get.isDarkMode ? pinkClr : mainColor,
          ),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: GridView.builder(
            itemCount: controller.categoryNameList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 14,
              crossAxisSpacing: 10,
              childAspectRatio: 0.70,
            ),
            itemBuilder: (context, index) {
              return Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      controller.getCategoryIndex(index);
                      Get.to(
                        () => CategoryItem(
                          categoryName: controller.categoryNameList[index],
                        ),
                      );
                    },
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage(controller.imageCategory[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextUtils(
                    text: controller.categoryNameList[index],
                    color: Get.isDarkMode
                        ? Colors.white
                        : Colors.black.withOpacity(0.5),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.none,
                  ),
                ],
              );
            },
          ),
        );
      }
    });
  }
}
