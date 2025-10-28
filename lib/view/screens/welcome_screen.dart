import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/bindings/auth_binding.dart';

import 'auth/login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Get.off(() => LoginScreen(), binding: AuthBinding());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/7470277.jpg',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}
