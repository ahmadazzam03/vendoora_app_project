import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/bindings/all_binding.dart';
import 'package:test_app/logic/controller/cart_controller.dart';
import 'package:test_app/logic/controller/main_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:badges/badges.dart' as badges;
import 'package:test_app/view/screens/cart_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final controller = Get.find<MainController>();
  final cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Get.isDarkMode ? darkGreyClr : mainColor,
          centerTitle: true,
          title: Text(
            controller.title[controller.currentIndex.value],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Get.isDarkMode ? Colors.white : Colors.white,
            ),
          ),
          actions: [
            Obx(
              () => badges.Badge(
                position: badges.BadgePosition.topEnd(top: 0, end: 3),
                badgeAnimation: badges.BadgeAnimation.slide(),
                showBadge: true, // لو false يختفي
                badgeStyle: const badges.BadgeStyle(
                  badgeColor: Colors.red,
                  padding: EdgeInsets.all(5),
                ),
                badgeContent: Text(
                  cartController.quantity().toString(), // عدد المنتجات
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                child: IconButton(
                  onPressed: () {
                    Get.to(() => CartScreen(), binding: AllBindings());
                  },
                  icon: const Icon(Icons.shopping_cart, color: Colors.white),
                ),
              ),
            ),
          ],
        ),

        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Get.isDarkMode ? darkGreyClr : Colors.white,
          currentIndex: controller.currentIndex.value,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              label: "",
              activeIcon: Icon(
                size: 30,
                Icons.home,
                color: Get.isDarkMode ? pinkClr : mainColor,
              ),
              icon: Icon(
                size: 30,
                Icons.home,
                color: Get.isDarkMode ? Colors.white : darkGreyClr,
              ),
            ),
            BottomNavigationBarItem(
              label: "",
              activeIcon: Icon(
                size: 30,
                Icons.category,
                color: Get.isDarkMode ? pinkClr : mainColor,
              ),
              icon: Icon(
                size: 30,
                Icons.category,
                color: Get.isDarkMode ? Colors.white : darkGreyClr,
              ),
            ),
            BottomNavigationBarItem(
              label: "",
              activeIcon: Icon(
                size: 30,
                Icons.favorite,
                color: Get.isDarkMode ? pinkClr : mainColor,
              ),
              icon: Icon(
                size: 30,
                Icons.favorite,
                color: Get.isDarkMode ? Colors.white : darkGreyClr,
              ),
            ),
            BottomNavigationBarItem(
              label: "",
              activeIcon: Icon(
                size: 30,
                Icons.settings,
                color: Get.isDarkMode ? pinkClr : mainColor,
              ),
              icon: Icon(
                size: 30,
                Icons.settings,
                color: Get.isDarkMode ? Colors.white : darkGreyClr,
              ),
            ),
          ],
          onTap: (value) {
            controller.currentIndex.value = value;
          },
        ),
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: controller.tabs.value,
        ),
      );
    });
  }
}
