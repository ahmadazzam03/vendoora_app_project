import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/auth_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class CheckWidgets extends StatelessWidget {
  CheckWidgets({super.key, this.onTap});

  final controller = Get.find<AuthController>();

  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
      builder: (_) {
        return Row(
          children: [
            InkWell(
              onTap: onTap,
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  color: Colors.grey.shade100,
                ),

                child: controller.isCheckBox
                    ? Get.isDarkMode
                          ? Icon(Icons.check, size: 32, color: pinkClr)
                          : Image.asset('assets/images/check.png')
                    : Container(),
              ),
            ),
            const SizedBox(width: 10),
            TextUtils(
              text: 'I accept  ',
              color: Get.isDarkMode ? Colors.white : Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w300,
              decoration: TextDecoration.none,
            ),

            GestureDetector(
              onTap: () {},
              child: TextUtils(
                text: 'terms & condition',
                color: Get.isDarkMode ? Colors.white : Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        );
      },
    );
  }
}
