import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/product_controller.dart';

class MyFavItem extends StatelessWidget {
  MyFavItem({
    super.key,
    required this.image,
    required this.salary,
    required this.title,
    required this.productId,
  });

  final String image;
  final double salary;
  final String title;
  final int productId;

  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 123,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8), // نصف قطر الزوايا
              child: Image.network(image, width: 123, fit: BoxFit.cover),
            ),

            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        color: Get.isDarkMode ? Colors.white : Colors.black,
                        fontSize: 20,
                      ),
                    ),

                    Text(
                      '\$ $salary',
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        color: Get.isDarkMode ? Colors.white : Colors.black,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Obx(
              () => IconButton(
                onPressed: () {
                  controller.managFavorites(productId);
                },
                icon: Icon(
                  controller.isFavorites(productId)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 34,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
