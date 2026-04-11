import 'dart:io';

import 'package:beltei_is_app/controllers/elearning/lessons/report_video_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';

class ReportVideoScreen extends StatefulWidget {
  final int videoId;
  final String? videoTitle;
  final bool isLesson;
  final int questionId;
  final String type;
  const ReportVideoScreen({super.key, required this.videoId, this.videoTitle, required this.isLesson, required this.questionId, required this.type});

  @override
  State<ReportVideoScreen> createState() => _ReportVideoScreenState();
}

class _ReportVideoScreenState extends State<ReportVideoScreen> {
  final reportVideoCon = Get.put(ReportVideoController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Scaffold(
            // APP BAR
            appBar: appBar(context),

            // BODY
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  // Title Lesson
                  if (widget.isLesson) lessonTitle(context, widget.videoTitle ?? 'No Title'),
                  if (widget.isLesson) SizedBox(height: 12),

                  if (!widget.isLesson) questionText(context),

                  // Report field
                  reportSection(context, widget.isLesson, () => setState(() {}), reportVideoCon),
                  const SizedBox(height: 12),

                  // Submit Button
                  submitButton(context, widget.videoId, () => setState(() {}), widget.questionId, widget.type),
                ],
              ),
            )),
      ),
    );
  }
}

/// APP BAR
PreferredSizeWidget appBar(BuildContext context) {
  return AppBar(
    backgroundColor: AppTheme().cardTheme,
    centerTitle: false,
    scrolledUnderElevation: 0,
    iconTheme: IconThemeData(color: AppTheme().textTheme),
    title: Text('report_video'.tr,
        style: TextStyle(
          fontSize: AppFontSize(context).descriptionLargeSize,
          fontFamily: AppFontStyle().fontMedium,
          color: AppTheme().textTheme,
        )),
  );
}

/// Lesson Title
Widget lessonTitle(BuildContext context, String videoTitle) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: AppTheme().cardTheme,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'lesson_title'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).smallSize,
            fontFamily: AppFontStyle().fontRegular,
            color: AppColor().secondaryText,
          ),
        ),
        SizedBox(height: 8),
        Text(
          videoTitle,
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().infoColor,
          ),
        ),
      ],
    ),
  );
}

/// Question Text
Widget questionText(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 10, bottom: 16),
    child: Row(
      children: [
        Icon(Icons.info, color: AppColor().warningColor, size: 22),
        const SizedBox(width: 5),
        Text('question_issue'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).descriptionLargeSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppTheme().textTheme,
            )),
      ],
    ),
  );
}

/// Report field
Widget reportSection(
  BuildContext context,
  bool isLesson,
  VoidCallback onChanged,
  ReportVideoController reportVideoCon,
) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: AppTheme().cardTheme,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // label
        textFieldLabel(context, onChanged, reportVideoCon),
        const SizedBox(height: 10),

        // field
        TextField(
          controller: reportVideoCon.reportVideoTxtCon,
          onChanged: (_) => onChanged(),
          maxLines: 4,
          cursorColor: AppColor().primaryColor,
          decoration: InputDecoration(
            fillColor: AppTheme().borderTheme.withOpacity(.7),
            filled: true,
            hintText: isLesson ? 'enter_ur_feedback'.tr : 'write_your_issue'.tr,
            hintStyle: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: AppColor().secondaryText,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.transparent,
              ),
            ),
          ),
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontRegular,
            color: AppTheme().textTheme,
          ),
        ),
        const SizedBox(height: 26),

        // ----------------------
        // label
        Text(' ${'attachment'.tr} (${'optional'.tr})',
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppTheme().textTheme,
            )),
        const SizedBox(height: 10),
        // Pick image
        GestureDetector(
          onTap: () => pickImage(ImageSource.gallery, context, reportVideoCon),
          child: Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppTheme().borderTheme.withOpacity(.7),
            ),
            child: Obx(() {
              final imageFile = reportVideoCon.selectedImageFile.value;
              if (imageFile != null) {
                return Image.file(
                  imageFile,
                  fit: BoxFit.cover,
                  // width: 100,
                  // height: 100,
                  errorBuilder: (context, error, stackTrace) {
                    return Shimmer.fromColors(
                      baseColor: AppTheme().skeletonbaseColorTheme,
                      highlightColor: AppTheme().skeletonhighlightColorTheme,
                      enabled: true,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: AppTheme().disableTheme,
                        ),
                      ),
                    );
                  },
                );
              }
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add_photo_alternate_outlined, color: AppColor().secondaryText, size: 18),
                  const SizedBox(width: 5),
                  Text('add_photo'.tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontRegular,
                        color: AppColor().secondaryText,
                      )),
                ],
              );
            }),
          ),
        )
      ],
    ),
  );
}

/// Function to pick and compress image
Future<void> pickImage(
  ImageSource source,
  BuildContext context,
  ReportVideoController reportVideoCon,
) async {
  try {
    final XFile? pickedFile = await reportVideoCon.picker.pickImage(
      source: source,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      final compressedImage = await _compressImage(imageFile);
      reportVideoCon.selectedImageFile.value = compressedImage;
    }
  } catch (e) {
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColor().darkBorder,
        content: Row(
          children: [
            Icon(Icons.info, color: AppColor().lightCard),
            SizedBox(width: 20),
            Expanded(
              child: Text(
                'somethingWrong'.tr,
                style: TextStyle(
                  // ignore: use_build_context_synchronously
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ),
          ],
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}

/// Function to compress image
Future<File> _compressImage(File file) async {
  final filePath = file.absolute.path;

  int lastIndex = filePath.lastIndexOf(RegExp(r'\.jpe?g$', caseSensitive: false));
  if (lastIndex == -1) {
    lastIndex = filePath.lastIndexOf('.');
  }

  final outPath = "${filePath.substring(0, lastIndex)}_compressed.jpg";

  final compressedImage = await FlutterImageCompress.compressAndGetFile(
    filePath,
    outPath,
    quality: 70,
    minWidth: 600,
    minHeight: 600,
  );
  return File(compressedImage!.path);
}

/// Label
Widget textFieldLabel(
  BuildContext context,
  VoidCallback onChanged,
  ReportVideoController reportVideoCon,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: ' ${'description'.tr}',
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize + 1,
                fontFamily: AppFontStyle().fontMedium,
                color: AppTheme().textTheme,
              ),
            ),
            TextSpan(
              text: ' *',
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize + 1,
                fontFamily: AppFontStyle().fontMedium,
                color: AppColor().dangerColor,
              ),
            ),
          ],
        ),
      ),
      GestureDetector(
        onTap: () {
          reportVideoCon.reportVideoTxtCon.clear();
          onChanged();
        },
        child: Text('${'clear'.tr} ',
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: reportVideoCon.reportVideoTxtCon.text.trim().isNotEmpty ? AppColor().dangerColor : AppTheme().disableTheme,
            )),
      )
    ],
  );
}

/// Submit Button
Widget submitButton(BuildContext context, int videoId, VoidCallback onChanged, int questionId, String type) {
  final reportVideoCon = Get.find<ReportVideoController>();
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: AppTheme().cardTheme,
    ),
    child: GestureDetector(
      onTap: reportVideoCon.reportVideoTxtCon.text.trim().isNotEmpty ? () => reportVideoCon.handleSubmit(context, questionId, type, videoId, onChanged: onChanged) : null,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: reportVideoCon.reportVideoTxtCon.text.trim().isNotEmpty ? AppColor().primaryColor : AppTheme().disableTheme.withOpacity(0.8),
        ),
        child: Text(
          'submit'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).descriptionLargeSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
