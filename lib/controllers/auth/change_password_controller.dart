import 'package:beltei_is_app/controllers/global/token_remove_controller.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  Rx<MessageResponseModel> changePassword = MessageResponseModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> changePasswords(
    final String password,
    final String newPassword,
    final String confirmPassword,
    BuildContext context,
  ) async {
    bool isDialogOpen = false;
    isLoading(true);
    if (!isDialogOpen) {
      showLoadingDialog();
    }
    try {
      isDialogOpen = true;
      final response = await BaseApiService().requests(
        endpoint: 'auth/change-password',
        method: Method.post,
        body: {
          "password": password,
          "new_password": newPassword,
          "confirm_password": confirmPassword,
        },
      );
      changePassword.value = MessageResponseModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
      // print(e);
    } finally {
      if (isDialogOpen) {
        Get.back();
        isDialogOpen = false;
      }
      isLoading(false);
    }
  }
}
