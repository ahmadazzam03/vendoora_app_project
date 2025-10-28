import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/setting_controller.dart';
import 'package:test_app/logic/controller/theme_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class DarkModeWidget extends StatelessWidget {
  DarkModeWidget({super.key});

  final controller = Get.find<SettingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildIconWidget(),

          // هنا الزر الذي ينتقل من lightMode  === > DarkMode
          Switch(
            value: controller.switchValue.value,
            onChanged: (value) {
              ThemeController().changesTheme();
              controller.switchValue.value = value;
            },
            activeColor: Colors.white, // لون الدائرة لما يكون On
            inactiveThumbColor: Colors.white, // لون الدائرة لما يكون Off
            activeTrackColor: Get.isDarkMode
                ? pinkClr
                : mainColor, // لون المسار لما يكون On
            inactiveTrackColor: Colors.grey.shade400, // لون المسار لما يكون Off
            materialTapTargetSize:
                MaterialTapTargetSize.shrinkWrap, // يقلل المساحة
            splashRadius: 20, // يعطي تأثير ضغط أنيق
          ),
        ],
      ),
    );
  }

  Widget buildIconWidget() {
    return Material(
      color: Colors.transparent,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: darkSettings,
            ),
            child: const Icon(Icons.dark_mode, color: Colors.white),
          ),

          const SizedBox(width: 20),

          TextUtils(
            text: "Dark Mode".tr,
            color: Get.isDarkMode ? Colors.white : Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ],
      ),
    );
  }
}
