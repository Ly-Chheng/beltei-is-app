import 'package:get/get.dart';

class SigninController extends GetxController {
  Future<void> handleSignin(
    String email,
    String password,
    int accountId,
  ) async {
    switch (accountId) {
      case 0:
        Get.toNamed('/student_dashboard');
      case 1:
        Get.toNamed('/parent_dashboard');
      case 2:
        Get.toNamed('/teacher_dashboard');
      default:
        Get.toNamed('/signin');
    }
  }
}
