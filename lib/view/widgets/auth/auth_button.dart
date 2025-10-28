import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({super.key, this.onPressed, required this.text});

  final Function()? onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Get.isDarkMode ? pinkClr : mainColor,
        minimumSize: Size(300, 50),
        shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(2)),
      ),
      child: TextUtils(
        text: text,
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.none,
      ),
    );
  }
}
