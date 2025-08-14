// lib/app/bindings/app_binding.dart
import 'package:get/get.dart';

import 'Login/Controller/LoginController.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LoginController());
  }
}
