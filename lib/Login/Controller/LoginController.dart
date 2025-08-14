
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_login/api/Auth.dart';

class LoginController extends GetxController {

  final isLoggedIn = false.obs;
  final isLoading = false.obs;

    final AuthService _authService = AuthService();
    

  // New: Simulate user login
  Future<void> login(String username, String password) async {
    // Simulate network delay
    isLoading.value = true;
    //---------------------------------IF USING API
    // try {
    //   final result = await _authService.login(username, password);

    //   if (result['success'] == true) {
    //     isLoggedIn.value = true;
    //     final role = result['role'] ?? 'user';

    //     if (role == 'admin') {
    //       Get.offAllNamed('/admin');
    //     } else {
    //       Get.offAllNamed('/');
    //     }

    //     Get.snackbar(
    //       "Login Success",
    //       "Welcome, $username!",
    //       snackPosition: SnackPosition.BOTTOM,
    //       backgroundColor: Colors.greenAccent,
    //       colorText: Colors.black,
    //     );
    //   } else {
    //     Get.snackbar(
    //       "Login Failed",
    //       result['message'] ?? "Invalid username or password.",
    //       snackPosition: SnackPosition.BOTTOM,
    //       backgroundColor: Colors.redAccent,
    //       colorText: Colors.white,
    //     );
    //   }
    // } catch (e) {
    //   Get.snackbar(
    //     "Error",
    //     e.toString(),
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: Colors.redAccent,
    //     colorText: Colors.white,
    //   );
    // } finally {
    //   isLoading.value = false;
    // }
 //---------------------------------HARDCODE
    if (username == 'user'  && password == 'password') {
      isLoggedIn.value = true;
      Get.offAllNamed('/'); // Navigate to home and remove all previous routes
      Get.snackbar(
        "Login Success",
        "Welcome, $username!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.greenAccent,
        colorText: Colors.black,
      );
    } else {
      Get.snackbar(
        "Login Failed",
        "Invalid username or password.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }

  // New: Simulate user logout
  void logout() {
    isLoggedIn.value = false;

    Get.offAllNamed('/login'); // Navigate to login and remove all previous routes
    Get.snackbar(
      "Logged Out",
      "You have been logged out.",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orangeAccent,
      colorText: Colors.black,
    );
  }

  // Lifecycle method: Called when the controller is initialized
  @override
  void onInit() {
    super.onInit();
    print("CounterController initialized");
    // Optionally add some initial items

  }

  // Lifecycle method: Called when the controller is ready
  @override
  void onReady() {
    super.onReady();
    print("CounterController ready");
  }

  // Lifecycle method: Called when the controller is about to be deleted
  @override
  void onClose() {
    print("CounterController closed");
    super.onClose();
  }
}
