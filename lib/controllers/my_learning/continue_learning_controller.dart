import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/configs/secure_local_storage.dart';
import 'package:beltei_is_app/controllers/auth/get_profile_controller.dart';
import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/continue_learning_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContinueLearningController extends GetxController {
  Rx<ContinueLearningModel> continueLearningList = ContinueLearningModel().obs;
  final refreshTokenFunc = Get.put(GetProfileController());
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchContinueLearning(
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'videos/latest-watched',
        method: Method.get,
      );
      continueLearningList.value = ContinueLearningModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      } else if (response['code'] == 401 && response['status'] == "UNAUTHORIZED") {
        await SecureLocalStorage.instance.delete("access_token");
        GlobalConfig.accessToken = null;
        await refreshTokenFunc.getRefreshToken();
        return;
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
