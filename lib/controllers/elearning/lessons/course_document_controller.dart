import 'package:beltei_is_app/controllers/global/token_remove_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/lessons/course_document_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseDocumentController extends GetxController {
  Rx<CourseDocumentModel> documentList = CourseDocumentModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchCourseDocuments(
    final int courseID,
    final int page,
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'subjects/documents?course_id=$courseID&pagination=$page',
        method: Method.get,
      );
      // print(response);
      documentList.value = CourseDocumentModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      errorMessage.value = 'Failed to load courses: $e';
      isLoading(false);
    }
  }
}
