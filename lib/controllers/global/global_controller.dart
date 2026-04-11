import 'package:get/get.dart';

class GlobalController extends GetxController {
  RxInt page = 20.obs;
  RxBool isLoadingMore = false.obs;

  // STUDENT DASHBOARD
  RxBool isPasswordChange = false.obs;
  RxString classId = '0'.obs;
}
