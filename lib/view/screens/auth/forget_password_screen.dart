import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/controller/auth_controller.dart';
import 'package:test_app/utils/my_string.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/auth/auth_button.dart';
import 'package:test_app/view/widgets/auth/auth_text_form_field.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  final controller = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Get.isDarkMode ? darkGreyClr : Colors.white,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'Forget Password',
            style: TextStyle(
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.close_rounded, size: 32),
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ),
          ],
        ),
        backgroundColor: context.theme.scaffoldBackgroundColor,
        body: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsetsGeometry.symmetric(horizontal: 25),
                    child: Text(
                      textAlign: TextAlign.center,
                      'if you want to recover your account, then please povide your email ID below',
                      style: TextStyle(
                        color: Get.isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Image.asset('assets/images/forgetpass copy.png', width: 270),

                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: AuthTextFormField(
                    controller: emailController,
                    obscureText: false,
                    validator: (value) {
                      if (!RegExp(validationEmail).hasMatch(value!)) {
                        return 'Enter valid email';
                      } else {
                        return null;
                      }
                    },
                    prefixIcon: Get.isDarkMode
                        ? Icon(Icons.email, size: 32, color: pinkClr)
                        : Image.asset('assets/images/email.png', width: 20),
                    suffixIcon: Text(""),
                    hintText: 'Email',
                  ),
                ),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: GetBuilder<AuthController>(
                    builder: (_) {
                      return AuthButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            String email = emailController.text.trim();
                            controller.resetPassword(email: email);
                          }
                        },
                        text: 'SEND',
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
