import 'package:get/route_manager.dart';
import 'package:test_app/language/ar.dart';
import 'package:test_app/language/en.dart';
import 'package:test_app/language/fr.dart';
import 'package:test_app/utils/my_string.dart';

class LocaliztionApp extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {ene: en, ara: ar, frf: fr};
}
