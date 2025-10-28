import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:test_app/logic/bindings/auth_binding.dart';
import 'package:test_app/logic/bindings/main_binding.dart';
import 'package:test_app/logic/bindings/product_binding.dart';

class AllBindings extends Bindings {
  @override
  void dependencies() {
    AuthBinding().dependencies();
    MainBinding().dependencies();
    ProductBinding().dependencies();
  }
}
