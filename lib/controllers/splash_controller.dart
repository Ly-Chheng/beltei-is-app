import 'dart:async';
import 'package:get/get.dart';
import 'package:beltei_is_app/screens/bottomTab/bottom_navigation_bar.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Timer(const Duration(seconds: 3), () {
      Get.off(() => const BottomNavigationBarScreen());
    });
  }
}
