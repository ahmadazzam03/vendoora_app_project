import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/cart_controller.dart';
import 'package:test_app/view/widgets/cart/cart_total.dart';
import 'package:test_app/view/widgets/cart/empty_cart.dart';
import 'package:test_app/view/widgets/cart/full_cart.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "My Cart",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Get.isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(
          color: Get.isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.productMap.isEmpty) {
                return EmptyCart();
              } else {
                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: controller.productMap.length,
                  addAutomaticKeepAlives: false,
                  addRepaintBoundaries: false,
                  cacheExtent: 250,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return FullCart(
                      index: index,
                      productModels: controller.productMap.keys.toList()[index],
                    );
                  },
                );
              }
            }),
          ),
          CartTotal(),
        ],
      ),
    );
  }
}
