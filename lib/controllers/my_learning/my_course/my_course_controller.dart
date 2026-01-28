import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/my_course/my_course_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyCourseController extends GetxController {
  Rx<MyCourseModel> myCourseList = MyCourseModel().obs;
  Rx<MyCourseModel> myCourseExpiredList = MyCourseModel().obs;

  var isLoading = true.obs;
  var errorMessage = ''.obs;

  var expiredLoading = false.obs;
  var expiredErrorMessage = ''.obs;

  Future<void> fetchMyCourse() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'enrollments/active',
        method: Method.get,
      );
      myCourseList.value = MyCourseModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }

  Future<void> fetchMyExpiredCourse(BuildContext context) async {
    expiredLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'enrollments/expired',
        method: Method.get,
      );
      myCourseExpiredList.value = MyCourseModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
