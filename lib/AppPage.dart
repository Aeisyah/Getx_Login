import 'package:get/get.dart';
import 'package:getx_login/Homebinding.dart';
import 'package:getx_login/Homescreen.dart';
import 'package:getx_login/Login/Binding/LoginBinding.dart';
import 'package:getx_login/Login/Controller/LoginController.dart';
import 'package:getx_login/Login/View/Loginpage.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: '/',
      page: () => const HomeScreen(),
      binding: HomeBinding(), // for Home(), // Attach binding
    ),
        GetPage(
      name: '/login',
      page: () => const LoginPage(),
      binding: Loginbinding(), // Attach binding
    ),
  ];
}
