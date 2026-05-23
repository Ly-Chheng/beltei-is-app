import 'package:get/get.dart';

class GlobalController extends GetxController {
  RxInt page = 20.obs;
  RxBool isLoadingMore = false.obs;
  RxBool isFullscreen = false.obs;

  // PARENT DASHBOARD
  RxString parentId = '0'.obs;
  RxString fatherName = ''.obs;
  RxString fatherImage = ''.obs;
  RxString motherName = ''.obs;
  RxString motherImage = ''.obs;

  // STUDENT DASHBOARD
  RxBool isPasswordChange = false.obs;
  RxString classId = '0'.obs;
  RxString className = ''.obs;
  RxString studentId = ''.obs;
  RxString studentNumber = ''.obs;
  RxString studentName = ''.obs;
  RxString schoolId = '0'.obs;
  RxString gradeLevelId = '0'.obs;
  RxString nextRoute = ''.obs;
  RxString otherRoute = ''.obs;
  RxString menusLabel = ''.obs;
}
