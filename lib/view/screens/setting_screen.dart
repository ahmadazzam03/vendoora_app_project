import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/setting/dark_mode_widget.dart';
import 'package:test_app/view/widgets/setting/language_widget.dart';
import 'package:test_app/view/widgets/setting/log_out_widget.dart';
import 'package:test_app/view/widgets/setting/profile_widget.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ProfileWidget(),
          const SizedBox(height: 10),
          Divider(
            color: Get.isDarkMode ? Colors.white : Colors.grey,
            thickness: 2,
          ),
          const SizedBox(height: 20),
          TextUtils(
            text: "GENERAL".tr,
            color: Get.isDarkMode ? pinkClr : mainColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
          const SizedBox(height: 20),
          DarkModeWidget(),
          const SizedBox(height: 20),
          LanguageWidget(),
          const SizedBox(height: 20),
          LogOutWidget(),
        ],
      ),
    );
  }
}
