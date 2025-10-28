import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:test_app/firebase_options.dart';
import 'package:test_app/language/localiztion.dart';
import 'package:test_app/logic/bindings/all_binding.dart';
import 'package:test_app/logic/controller/theme_controller.dart';
import 'package:test_app/routes/routes.dart';
import 'package:test_app/utils/my_string.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/screens/auth/login_screen.dart';
import 'package:test_app/view/screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
  runApp(AsrooShop());
}

class AsrooShop extends StatelessWidget {
  const AsrooShop({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //هنا لحفظ اللغة
      locale: Locale(GetStorage().read<String>('lang').toString()),
      // هنا تضم جميع اللغات
      translations: LocaliztionApp(),

      // هنا اول لغة تعرض في التطبيق حين فتحه
      fallbackLocale: Locale(ene),

      theme: ThemesApp.light,
      darkTheme: ThemesApp.dark,
      themeMode: ThemeController().themeDataGet,
      defaultTransition: Transition.zoom,
      transitionDuration: Duration(milliseconds: 400),
      debugShowCheckedModeBanner: false,

      // هنا المعلومات تعتمد على اللوجيك في داخل ملف AuthController
      initialRoute:
          FirebaseAuth.instance.currentUser != null ||
              GetStorage().read<bool>('auth') == true
          ? AppRoutes.mainScreen
          : AppRoutes.login,
      getPages: [
        GetPage(
          name: AppRoutes.mainScreen,
          page: () => MainScreen(),
          binding: AllBindings(),
        ),
        GetPage(
          name: AppRoutes.login,
          page: () => LoginScreen(),
          binding: AllBindings(),
        ),
      ],
    );
  }
}
