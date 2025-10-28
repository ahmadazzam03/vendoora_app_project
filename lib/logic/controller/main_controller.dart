import 'package:get/get.dart';
import 'package:test_app/view/screens/category_screen.dart';
import 'package:test_app/view/screens/favorite_screen.dart';
import 'package:test_app/view/screens/home_screen.dart';
import 'package:test_app/view/screens/setting_screen.dart';

class MainController extends GetxController {
  RxInt currentIndex = 0.obs;

  final tabs = [
    HomeScreen(),
    CategoryScreen(),
    FavoriteScreen(),
    SettingScreen(),
  ].obs;

  final title = ['Clothes Shop', 'Categories', 'Favorites', 'Settings'].obs;
}
