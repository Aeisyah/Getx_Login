// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_login/Login/Binding/LoginBinding.dart';
import 'package:getx_login/Login/Controller/LoginController.dart';
import 'package:getx_login/Login/View/Loginpage.dart';

import 'AppPage.dart';


void main() {
  //Get.put(LoginController()); // make it available everywhere immediately (first time need to put here)
  runApp(MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //final loginController = Get.find<LoginController>(); // now safe
    return GetMaterialApp(
      title: 'GetX Starter',
      initialRoute: '/',
      getPages: AppPages.routes,
      // builder: (context, child) {
      //   return Obx(() {
      //     return loginController.isLoggedIn.value
      //         ? child!
      //         : const LoginPage();
      //   });
      // },
    );
  }
}
