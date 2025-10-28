import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/auth_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class LogOutWidget extends StatelessWidget {
  LogOutWidget({super.key});

  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
      builder: (_) => Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: () async {
            await Get.defaultDialog(
              title: 'You Are Sure ?',
              titleStyle: TextStyle(
                color: Get.isDarkMode ? Colors.white : darkGreyClr,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
              content: Text('Do you want to exit from app?'),
              onConfirm: () {
                controller.signOutFormApp();
              },
              onCancel: () {
                Get.back();
              },
              radius: 30,
              textCancel: " No ",
              textConfirm: " Yes ",
              cancelTextColor: Get.isDarkMode ? Colors.white : Colors.black,
              confirmTextColor: Get.isDarkMode ? Colors.white : Colors.black,
              buttonColor: Get.isDarkMode ? pinkClr : mainColor,
            );
          },
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: logOutSettings,
                ),
                child: const Icon(Icons.logout, color: Colors.white),
              ),

              const SizedBox(width: 20),

              TextUtils(
                text: "LogOut".tr,
                color: Get.isDarkMode ? Colors.white : Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
