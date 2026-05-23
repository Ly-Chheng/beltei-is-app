import 'package:audioplayers/audioplayers.dart';
import 'package:beltei_is_app/models/accounts/student/homework/student_homework_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/audio_widget.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:beltei_is_app/widgets/pdf_view_widget.dart';
import 'package:beltei_is_app/widgets/youtube_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentHomeworkDetailScreen extends StatefulWidget {
  const StudentHomeworkDetailScreen({super.key});

  @override
  State<StudentHomeworkDetailScreen> createState() => _StudentHomeworkDetailScreenState();
}

class _StudentHomeworkDetailScreenState extends State<StudentHomeworkDetailScreen> {
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    Get.put(AudioPlayerController());
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Data item = Get.arguments as Data;

    DateTime dueDate = item.homeworkDueDate != null ? DateTime.parse(item.homeworkDueDate!) : DateTime.now();
    bool isOverdue = dueDate.isBefore(DateTime.now()) && !(dueDate.year == DateTime.now().year && dueDate.month == DateTime.now().month && dueDate.day == DateTime.now().day);

    return Scaffold(
      appBar: customAppBar(title: 'homework'.tr, context: context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppTheme().borderTheme, width: 0.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "instruction".tr,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontBold,
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      color: AppTheme().textTheme,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.homeworkTitle ?? "",
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme,
                      height: 1.6,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildInfoRow(Icons.event_note_rounded, 'from_date'.tr, item.homeworkDate ?? ""),
                  const SizedBox(height: 5),
                  _buildInfoRow(Icons.history_toggle_off_rounded, 'to_date'.tr, item.homeworkDueDate ?? "", isUrgent: isOverdue),
                  const SizedBox(height: 10),
                  _buildTypeChip(item.homeworkFileType),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 3. ATTACHMENT SECTION
            Text(
              "attachment".tr,
              style: TextStyle(
                fontFamily: AppFontStyle().fontBold,
                fontSize: AppFontSize(context).descriptionLargeSize,
                color: AppTheme().textTheme,
              ),
            ),
            const SizedBox(height: 12),
            _buildAttachmentContainer(item, context, player),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ========================
  Widget _buildTypeChip(String? type) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColor().primaryColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _getTypeLabel(type),
        style: TextStyle(color: AppColor().primaryColor, fontSize: 11, fontFamily: AppFontStyle().fontMedium),
      ),
    );
  }

  // ========================
  Widget _buildInfoRow(IconData icon, String label, String value, {bool isUrgent = false}) {
    final locale = Get.locale == const Locale('km', 'KM')
        ? 'km_KH'
        : Get.locale == const Locale('en', 'US')
            ? 'en_US'
            : 'zh_CN';

    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[400]),
        const SizedBox(width: 10),
        Text("$label: ",
            style: TextStyle(
              color: AppColor().secondaryText,
              fontSize: AppFontSize(Get.context!).subNormalSize,
              fontFamily: AppFontStyle().fontRegular,
              letterSpacing: 0,
            )),
        Text(
          DateFormat('EEEE d MMMM, y', locale).format(DateFormat("yyyy-MM-dd").parse(value)),
          style: TextStyle(
            color: isUrgent ? AppColor().dangerColor : AppTheme().textTheme.withOpacity(.5),
            fontSize: AppFontSize(Get.context!).subNormalSize,
            fontFamily: AppFontStyle().fontRegular,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }

  // ========================
  Widget _buildAttachmentContainer(Data item, BuildContext context, AudioPlayer player) {
    String type = item.homeworkFileType?.toLowerCase() ?? '';

    return GestureDetector(
      onTap: () => _handleAttachmentTap(item),
      child: Container(
        // height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppTheme().borderTheme, width: 0.5),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: _buildPreviewContent(type, item, player),
        ),
      ),
    );
  }

  // ========================
  Widget _buildPreviewContent(String type, Data item, AudioPlayer player) {
    switch (type) {
      case 'youtube':
        return AspectRatio(
          aspectRatio: 16 / 9,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: YoutubePlayerWidget(
              videoUrl: item.homeworkFileUrl ?? '',
            ),
          ),
        );
      case 'pdf':
        return Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.description_rounded, size: 60, color: AppColor().secondaryColor),
              const SizedBox(height: 8),
              Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColor().secondaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColor().secondaryColor.withOpacity(0.1), width: 0.5),
                  ),
                  child: Text("view_pdf".tr,
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontRegular,
                        fontSize: AppFontSize(Get.context!).normalTextSize,
                        color: AppColor().secondaryColor,
                        height: 0,
                        letterSpacing: 0,
                      ))),
            ],
          ),
        );
      case 'audio':
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: PlayerWidget(
            player: player,
            audioUrls: [item.homeworkFileUrl ?? ''],
          ),
        );
      case 'image':
        return customImageView(imageUrl: item.homeworkFileUrl ?? "", width: double.infinity);
      default:
        return Image.network(item.homeworkFileUrl ?? "", fit: BoxFit.cover);
    }
  }

  void _handleAttachmentTap(Data item) {
    String type = item.homeworkFileType?.toLowerCase() ?? '';
    if (type == 'image') {
      showFullScreenImage(item.homeworkFileUrl.toString(), '');
    } else if (type == 'pdf') {
      Get.to(() => PdfViewWidget(pdfUrl: item.homeworkFileUrl ?? "", title: item.homeworkTitle ?? ""));
    }
  }

  String _getTypeLabel(String? type) {
    switch (type?.toLowerCase()) {
      case 'audio':
        return "audio".tr;
      case 'youtube':
        return "video".tr;
      case 'image':
        return "image".tr;
      case 'pdf':
        return "document".tr;
      default:
        return "document".tr;
    }
  }
}
