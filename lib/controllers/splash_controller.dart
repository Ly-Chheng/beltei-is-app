import 'dart:async';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/screens/bottomNavigation/bottom_navigation_bar.dart';
import 'package:beltei_is_app/screens/onboarding/on_boarding_screen.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    final isOnboarding = GetStorage().read("isOnboarding");
    final isSkip = GetStorage().read("isSkip");
    final accessToken = GlobalConfig.accessToken;
    Timer(
      const Duration(seconds: 0),
      () => isOnboarding != null
          ? accessToken != null
              ? Get.off(() => BottomNavigationBarScreen())
              : isSkip != null
                  ? Get.off(() => BottomNavigationBarScreen())
                  : Get.off(() => SignInScreen(fromMyLearning: false))
          : Get.off(() => OnBoardingScreen()),
    );
  }
}
