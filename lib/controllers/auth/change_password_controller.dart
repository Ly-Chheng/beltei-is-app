import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_alert_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  Rx<MessageResponseModel> parentChangePassword = MessageResponseModel().obs;
  final authCon = Get.put(AuthController());
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // ===============================
  // CHANGE PASSWORD ACCOUNT STUDENT
  // ===============================
  Future<void> studentChangePasswords(
    final String password,
    final String newPassword,
    final String confirmPassword,
    BuildContext context,
  ) async {
    isLoading(true);
    await Future.delayed(const Duration(milliseconds: 1000));
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/change-password',
        baseUrl: BaseUrl.school,
        method: Method.post,
        body: {
          "old_password": password,
          "new_password": newPassword,
          "confirm_password": confirmPassword,
        },
      );
      parentChangePassword.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 200) {
        if (Get.context!.mounted) {
          customAlert(
            context: Get.context!,
            desc: response['description'] ?? 'somethingWrong'.tr,
            onPressed: () => {
              authCon.logout(),
            },
            color: AppColor().successColor,
            icon: Icons.check_circle_rounded,
          );
        }
      } else {
        customAlert(
          context: Get.context!,
          desc: response['message'] ?? 'somethingWrong'.tr,
          onPressed: () => Get.back(),
          color: AppColor().dangerColor,
        );
      }
    } catch (e) {
      customAlert(
        context: Get.context!,
        desc: 'somethingWrong'.tr,
        onPressed: () => Get.back(),
        color: AppColor().dangerColor,
      );
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // CHANGE PASSWORD ACCOUNT PARENT
  // ===============================
  Future<void> parentChangePasswords(
    final String password,
    final String newPassword,
    final String confirmPassword,
    BuildContext context,
  ) async {
    isLoading(true);
    await Future.delayed(const Duration(milliseconds: 1000));
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'accounts/change-password',
        baseUrl: BaseUrl.parent,
        fields: {
          "current_password": password,
          "new_password": newPassword,
          "new_password_confirmation": confirmPassword,
        },
      );
      parentChangePassword.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 200) {
        if (Get.context!.mounted) {
          customAlert(
            context: Get.context!,
            desc: response['description'] ?? 'somethingWrong'.tr,
            onPressed: () => {
              authCon.logout(),
            },
            color: AppColor().successColor,
            icon: Icons.check_circle_rounded,
          );
        }
      } else {
        customAlert(
          context: Get.context!,
          desc: response['description'] ?? 'somethingWrong'.tr,
          onPressed: () => Get.back(),
          color: AppColor().dangerColor,
        );
      }
    } catch (e) {
      customAlert(
        context: Get.context!,
        desc: 'somethingWrong'.tr,
        onPressed: () => Get.back(),
        color: AppColor().dangerColor,
      );
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // CHANGE PASSWORD PIN
  // ===============================
  Future<void> parentChangePin(
    final String password,
    final String newPassword,
    final String confirmPassword,
    BuildContext context,
  ) async {
    isLoading(true);
    await Future.delayed(const Duration(milliseconds: 1000));
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'security/change-pin',
        baseUrl: BaseUrl.parent,
        fields: {
          "current_pin": password,
          "pin": newPassword,
          "confirmation_pin": confirmPassword,
        },
      );
      parentChangePassword.value = MessageResponseModel.fromJson(response);
    } catch (e) {
      customAlert(
        context: Get.context!,
        desc: 'somethingWrong'.tr,
        onPressed: () => Get.back(),
        color: AppColor().dangerColor,
      );
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
