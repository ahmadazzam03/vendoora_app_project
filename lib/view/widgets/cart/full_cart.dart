import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/cart_controller.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/utils/theme.dart';

class FullCart extends StatelessWidget {
  FullCart({super.key, required this.productModels, required this.index});

  final ProductModels productModels;
  final int index;

  final controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة المنتج
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              bottomLeft: Radius.circular(16),
            ),
            child: Image.network(
              productModels.image,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          // تفاصيل المنتج + زر الحذف داخل Expanded
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان
                  Text(
                    productModels.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                  Text(
                    "\$ ${controller.productSubTotal[index].toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 16,
                      color: Get.isDarkMode ? pinkClr : mainColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // أزرار الكمية + زر الحذف
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() {
                        final qty = controller.productMap[productModels] ?? 0;
                        return Row(
                          children: [
                            _qtyButton(Icons.remove, () {
                              controller.removeProductFromCart(productModels);
                            }),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                '$qty',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            _qtyButton(Icons.add, () {
                              controller.addProductToCart(productModels);
                            }),
                          ],
                        );
                      }),

                      GestureDetector(
                        onTap: () {
                          controller.removeOneProduct(productModels);
                        },
                        child: Icon(
                          Icons.delete,
                          color: Get.isDarkMode ? pinkClr : mainColor,
                          size: 32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, Function() onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Get.isDarkMode ? pinkClr : mainColor),
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
        ),
        child: Icon(
          icon,
          color: Get.isDarkMode ? pinkClr : mainColor,
          size: 20,
        ),
      ),
    );
  }
}
