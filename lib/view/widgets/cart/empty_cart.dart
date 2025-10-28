import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "No Item Was Found",
        style: TextStyle(color: Get.isDarkMode ? Colors.white : Colors.black),
      ),
    );
  }
}
