import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/logic/bindings/auth_binding.dart';
import 'package:test_app/logic/controller/auth_controller.dart';
import 'package:test_app/utils/my_string.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/screens/auth/forget_password_screen.dart';
import 'package:test_app/view/screens/auth/signup_screen.dart';
import 'package:test_app/view/widgets/auth/auth_button.dart';
import 'package:test_app/view/widgets/auth/auth_text_form_field.dart';
import 'package:test_app/view/widgets/auth/container_under.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final controller = Get.find<AuthController>();

  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Get.isDarkMode ? darkGreyClr : Colors.white,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height / 1.3,
                child: Padding(
                  padding: EdgeInsets.only(left: 25, right: 25, top: 40),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            TextUtils(
                              text: 'LOG',
                              color: Get.isDarkMode ? pinkClr : mainColor,
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.none,
                            ),

                            const SizedBox(width: 4),
                            TextUtils(
                              text: 'IN',
                              color: Get.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.none,
                            ),
                          ],
                        ),
                        const SizedBox(height: 50),
                        AuthTextFormField(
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
                              : Image.asset(
                                  'assets/images/email.png',
                                  width: 20,
                                ),
                          suffixIcon: Text(""),
                          hintText: 'Email',
                        ),
                        const SizedBox(height: 15),
                        GetBuilder<AuthController>(
                          builder: (_) {
                            return AuthTextFormField(
                              controller: passwordController,
                              obscureText: controller.isVisible ? false : true,
                              validator: (value) {
                                if (value.toString().length < 6) {
                                  return 'Password is a very weak ';
                                } else {
                                  return null;
                                }
                              },
                              prefixIcon: Get.isDarkMode
                                  ? Icon(Icons.lock, size: 32, color: pinkClr)
                                  : Image.asset('assets/images/lock.png'),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  controller.visible();
                                },
                                icon: controller.isVisible
                                    ? Icon(
                                        Icons.visibility_off,
                                        color: Colors.black,
                                      )
                                    : Icon(
                                        Icons.visibility,
                                        color: Colors.black,
                                      ),
                              ),
                              hintText: 'Password',
                            );
                          },
                        ),
                        const SizedBox(height: 2),
                        TextButton(
                          onPressed: () {
                            Get.to(
                              () => ForgetPasswordScreen(),
                              binding: AuthBinding(),
                            );
                          },
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: TextUtils(
                              text: 'Forget Password ?',
                              color: Get.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 25),
                        GetBuilder<AuthController>(
                          builder: (_) {
                            return AuthButton(
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  String email = emailController.text.trim();
                                  String password = passwordController.text;
                                  controller.logInUsingFirebase(
                                    email: email,
                                    password: password,
                                  );
                                }
                              },
                              text: 'LOG IN',
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        TextUtils(
                          text: 'OR',
                          color: Get.isDarkMode ? pinkClr : Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.none,
                        ),
                        const SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GetBuilder<AuthController>(
                              builder: (_) {
                                return InkWell(
                                  onTap: () {
                                    controller.googleSignUpApp();
                                  },
                                  child: Image.asset(
                                    'assets/images/google.png',
                                  ),
                                );
                              },
                            ),
                            const SizedBox(width: 20),
                            InkWell(
                              onTap: () {},
                              child: Image.asset('assets/images/facebook.png'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              ContainerUnder(
                onPressed: () {
                  Get.off(() => SignupScreen(), binding: AuthBinding());
                },
                title: "Don't have an Account ?",
                titleLink: 'SignUp',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
