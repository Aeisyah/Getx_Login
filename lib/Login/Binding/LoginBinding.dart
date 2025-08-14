// lib/app/bindings/app_binding.dart
import 'package:get/get.dart';

import '../Controller/LoginController.dart';

class Loginbinding extends Bindings {
  @override
  void dependencies() {
  Get.lazyPut(() => LoginController()); // ✅ Correct
  }
}
