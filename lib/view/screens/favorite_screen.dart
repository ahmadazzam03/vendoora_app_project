import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/product_controller.dart';
import 'package:test_app/view/widgets/favorite/my_fav_item.dart';

class FavoriteScreen extends StatelessWidget {
  FavoriteScreen({super.key});

  final controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: Obx(() {
        if (controller.favProductList.isEmpty) {
          return Center(
            child: Text(
              'No Item Was Found !',
              style: TextStyle(
                color: Get.isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          );
        } else {
          return ListView.builder(
            itemCount: controller.favProductList.length,
            itemBuilder: (context, index) {
              return MyFavItem(
                title: controller.favProductList[index].title,
                salary: controller.favProductList[index].price,
                image: controller.favProductList[index].image,
                productId: controller.favProductList[index].id,
              );
            },
          );
        }
      }),
    );
  }
}
