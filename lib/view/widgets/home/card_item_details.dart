import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/cart_controller.dart';
import 'package:test_app/logic/controller/product_controller.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class CardItemDetails extends StatelessWidget {
  CardItemDetails({
    super.key,
    required this.image,
    required this.price,
    required this.rating,
    required this.productId,
    required this.productModels,
    required this.onTap,
  });

  final String image;
  final double price;
  final double rating;
  final int productId;
  final ProductModels productModels;

  final Function() onTap;

  final controller = Get.find<ProductController>();
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 10, top: 8, bottom: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 6,
                spreadRadius: .9,
                color: Colors.grey.shade400,
              ),
            ],
          ),
          child: Column(
            children: [
              /// الجزء الخاص بالأزرار (الفافوريت + السلة)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// زر الفافوريت (يحتاج Obx لأنه يعتمد على Rx)
                  Obx(() {
                    final isFav = controller.isFavorites(productId);
                    return IconButton(
                      onPressed: () {
                        controller.managFavorites(productId);
                      },
                      icon: isFav
                          ? const Icon(
                              Icons.favorite,
                              color: Colors.red,
                              size: 18,
                            )
                          : const Icon(
                              Icons.favorite_outline,
                              color: Colors.black,
                              size: 18,
                            ),
                    );
                  }),

                  /// زر الإضافة للسلة (عادي ما يحتاج Obx)
                  IconButton(
                    onPressed: () {
                      cartController.addProductToCart(productModels);
                    },
                    icon: const Icon(
                      Icons.add,
                      color: Colors.black54,
                      size: 18,
                    ),
                  ),
                ],
              ),

              /// الجزء الخاص بالصورة + السعر + الريتنج
              Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: double.infinity,
                    height: 145,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(image),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  Positioned(
                    bottom: 6,
                    child: Container(
                      margin: const EdgeInsets.only(left: 15),
                      width: 135,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.grey.withAlpha(120),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextUtils(
                              text: 'Rate $rating',
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                            ),
                            const VerticalDivider(
                              thickness: 1,
                              color: Colors.black,
                              width: 5,
                              indent: 3,
                              endIndent: 3,
                            ),
                            TextUtils(
                              text: "\$ $price",
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
