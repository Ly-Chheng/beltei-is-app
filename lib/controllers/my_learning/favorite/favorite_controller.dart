import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/favorite/add_to_favorite_model.dart';
import 'package:beltei_is_app/models/my_learning/favorite/student_favorite_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  Rx<AddToFavoriteModel> addToFavorite = AddToFavoriteModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> addStudentFavorite(
    final int subjectId,
    BuildContext context,
  ) async {
    showLoadingDialog();
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'favorites/subject?subject_id=$subjectId',
        method: Method.post,
      );
      addToFavorite.value = AddToFavoriteModel.fromJson(response);
      isLoading(false);
      Get.back();

      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      Get.back();
      isLoading(true);
    }
  }

  /// FAVORITE LIST
  Rx<StudentFavoriteModel> studentFavorite = StudentFavoriteModel().obs;
  var favIsLoading = true.obs;
  var favErrorMessage = ''.obs;

  Future<void> fetchStudentFavorite(
    final int page,
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'favorites/subject?pagination=$page',
        method: Method.get,
      );
      studentFavorite.value = StudentFavoriteModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
