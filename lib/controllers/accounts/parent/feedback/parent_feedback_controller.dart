import 'dart:io';
import 'package:beltei_is_app/models/accounts/parent/feedback/parent_feedback_modal.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_alert_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentFeedbackController extends GetxController {
  Rx<FeedbackProgramModel> feedbackProgram = FeedbackProgramModel().obs;
  Rx<MessageResponseModel> feedbackSubmit = MessageResponseModel().obs;

  var feedbackProgramLoading = false.obs;
  var feedbackProgramErrorMessage = ''.obs;

  var submitLoding = false.obs;
  var submitErrorMessage = ''.obs;

  // ===============================
  // GET FAMILY MEMBER
  // ===============================
  Future<void> fetchFeedbackProgram() async {
    feedbackProgramLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'guest/get-programs',
        method: Method.get,
        baseUrl: BaseUrl.parent,
      );
      feedbackProgram.value = FeedbackProgramModel.fromJson(response);
    } catch (e) {
      feedbackProgramErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      feedbackProgramLoading(false);
    }
  }

  // ===============================
  // UPDATE FAMILY MEMBER
  // ===============================
  Future<void> submitFeedback(
    File? attachment,
    String title,
    String message,
    String schoolProgram,
    BuildContext context,
  ) async {
    submitLoding(true);
    bool hasImage = attachment != null && attachment.path.isNotEmpty;
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'accounts/feedback',
        baseUrl: BaseUrl.parent,
        fields: {
          'title': title,
          'message': message,
          'is_anonymous': 'false',
          'school_program': schoolProgram,
        },
        file: hasImage ? attachment : null,
        fileFieldName: 'attachment',
      );

      feedbackSubmit.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 200) {
        if (Get.context!.mounted) {
          customAlert(
            context: Get.context!,
            desc: 'update_success_msg'.tr,
            onPressed: () => Get.back(),
            color: AppColor().successColor,
            icon: Icons.check_circle_rounded,
          );
        } else {
          customAlert(
            context: Get.context!,
            desc: response['description'] ?? 'somethingWrong'.tr,
            onPressed: () => Get.back(),
            color: AppColor().dangerColor,
          );
        }
      }
    } catch (e) {
      submitErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      submitLoding(false);
    }
  }
}
