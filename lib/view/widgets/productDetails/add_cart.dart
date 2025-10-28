import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/cart_controller.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class AddCart extends StatelessWidget {
  AddCart({super.key, required this.productModels, required this.price});

  final ProductModels productModels;
  final double price;

  final controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      width: double.infinity,
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextUtils(
                text: 'Price',
                color: Colors.grey,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.none,
              ),

              TextUtils(
                text: '\$ $price',
                color: Get.isDarkMode ? Colors.white : Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.none,
              ),
            ],
          ),
          const SizedBox(width: 10),

          Expanded(
            child: ElevatedButton(
              onPressed: () {
                controller.addProductToCart(productModels);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Get.isDarkMode ? pinkClr : mainColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Add To Cart  ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
