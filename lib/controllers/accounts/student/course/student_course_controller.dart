import 'package:beltei_is_app/models/accounts/student/course/student_bookmark_model.dart';
import 'package:beltei_is_app/models/accounts/student/course/student_course_model.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentCourseController extends GetxController {
  Rx<StudentCourseModel> studentCourse = StudentCourseModel().obs;
  Rx<StudentBookmarkModel> studentBookmark = StudentBookmarkModel().obs;
  Rx<MessageResponseModel> messageResponse = MessageResponseModel().obs;

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  var isBookmarkLoading = false.obs;
  var bookmarkErrorMessage = ''.obs;

  RxInt selectedTab = 0.obs;
  RxString deletingSubjectId = ''.obs;

  // ===============================
  // GET STUDENT COURSE
  // ===============================
  Future<void> fetchStudentCourse(int courseType) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'payment/get-purchasing',
        baseUrl: BaseUrl.school,
        method: Method.get,
        query: {
          'type': courseType.toString(),
        },
      );
      if (courseType == 0) {
        studentCourse.value = StudentCourseModel.fromJson(response);
      } else {
        studentBookmark.value = StudentBookmarkModel.fromJson(response);
      }
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  Future<void> handleSaveBookMark(String subjectId, BuildContext context) async {
    deletingSubjectId.value = subjectId.toString();
    isBookmarkLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/save-bookmarks',
        baseUrl: BaseUrl.school,
        method: Method.post,
        query: {
          'subject_id': subjectId,
        },
      );
      messageResponse.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 200) {
        await fetchStudentCourse(selectedTab.value);
        messageAlert(response['bookmarked'], context, AppColor().successColor);
      } else {
        messageAlert(response['bookmarked'], context, AppColor().warningColor);
      }
    } catch (e) {
      bookmarkErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      isBookmarkLoading(false);
      deletingSubjectId.value = '';
    }
  }
}

// Message Alert
void messageAlert(String message, BuildContext context, Color color) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message.tr,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
            fontSize: AppFontSize(context).normalTextSize,
            letterSpacing: 0,
          )),
      backgroundColor: AppColor().dangerColor,
      duration: const Duration(seconds: 2)));
}
