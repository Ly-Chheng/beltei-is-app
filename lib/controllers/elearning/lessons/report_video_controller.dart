import 'dart:io';

import 'package:beltei_is_app/models/menus/elearning/lessons/report_video_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ReportVideoController extends GetxController {
  Rx<ReportVideoModel> reportVideo = ReportVideoModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // use in screen
  final TextEditingController reportVideoTxtCon = TextEditingController();
  final ImagePicker picker = ImagePicker();
  Rx<File?> selectedImageFile = Rx<File?>(null); // Store File object

  Future<void> submitVideoReport(
    final int lessonId,
    final String? message,
    final File? attachment,
    final int questionId,
    final String type,
  ) async {
    isLoading(true);
    showLoadingDialog();
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'videos/complaint',
        fileFieldName: 'attachment',
        file: attachment,
        fields: {
          "course_video_id": lessonId.toString(),
          "complaint": message.toString(),
          "complaint_type": type.toString(),
          if (questionId != 0 && type == 'quiz') "quiz_id": questionId.toString(),
        },
      );

      reportVideo.value = ReportVideoModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
      Get.back();
    }
  }

  Future<void> handleSubmit(
    BuildContext context,
    int questionId,
    String type,
    int videoId, {
    required VoidCallback onChanged,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();

    await submitVideoReport(videoId, reportVideoTxtCon.text.trim(), selectedImageFile.value, questionId, type);

    final response = reportVideo.value;

    if (response.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.message, color: AppColor().lightCard),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  response.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 3),
        ),
      );

      reportVideoTxtCon.clear();
      selectedImageFile.value = null;
      onChanged();
      Get.back();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().dangerColor,
          content: Row(
            children: [
              Icon(Icons.info, color: AppColor().lightCard),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  response.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }
}
