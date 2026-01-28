import 'dart:io';
import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateProfileController extends GetxController {
  Rx<MessageResponseModel> updateProfile = MessageResponseModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> updateProfileUser(
    final String firstName,
    final String lastName,
    final String phoneNumber,
    final String email,
    final String dob,
    final int gender,
    final File? profile,
    BuildContext context,
  ) async {
    bool isDialogOpen = false;
    isLoading(true);
    if (!isDialogOpen) {
      showLoadingDialog();
    }

    try {
      isDialogOpen = true;
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'auth/profile/update',
        fields: {
          'firstname': firstName,
          'lastname': lastName,
          'phone_number': phoneNumber,
          'email': email,
          'dob': dob,
          'gender': gender.toString(),
        },
        file: profile,
        fileFieldName: 'profile',
      );
      updateProfile.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      if (isDialogOpen) {
        Get.back();
        isDialogOpen = false;
      }
      isLoading(false);
    }
  }
}
