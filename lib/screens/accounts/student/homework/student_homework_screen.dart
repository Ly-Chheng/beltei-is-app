import 'package:beltei_is_app/controllers/accounts/student/homework/student_homework_controller.dart';
import 'package:beltei_is_app/models/accounts/student/homework/student_homework_model.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Assuming you have your standard BELTEI utils
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:intl/intl.dart';

class StudentHomeworkScreen extends StatelessWidget {
  const StudentHomeworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studentHomeworkCon = Get.put(StudentHomeworkController());

    return Scaffold(
        appBar: customAppBar(title: 'homework'.tr, context: context),
        body: Obx(() {
          final homeworkData = studentHomeworkCon.studentHomework.value.data;
          final statusCode = studentHomeworkCon.studentHomework.value.code;
          final isLoading = studentHomeworkCon.isLoading.value;

          if (isLoading && homeworkData == null) return loadingWidget(context);
          if (statusCode != 200 || homeworkData == null || homeworkData.isEmpty) return noDataWidget(context);

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: homeworkData.length,
            itemBuilder: (context, index) {
              final items = homeworkData[index];
              return _buildModernHomeworkCard(items, context);
            },
          );
        }));
  }
}

Widget _buildModernHomeworkCard(Data item, BuildContext context) {
  // Logic for due date status
  final locale = Get.locale == const Locale('km', 'KM') ? 'km_KH' : Get.locale == const Locale('en', 'US') ? 'en_US' : 'zh_CN';
  DateTime dueDate = DateTime.parse(item.homeworkDueDate ?? '');
  bool isOverdue = dueDate.isBefore(DateTime.now()) && !(dueDate.year == DateTime.now().year && dueDate.month == DateTime.now().month && dueDate.day == DateTime.now().day);

  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: AppTheme().cardTheme,
      borderRadius: BorderRadius.circular(5),
      boxShadow: [
        BoxShadow(
          color: AppColor().primaryColor.withOpacity(0.05),
          blurRadius: 15,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Column(
      children: [
        // Top Section: Icon and Titles
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // customImageView(imageUrl: isYoutube ? "https://img.youtube.com/vi/${item.homeworkFileUrl}/maxresdefault.jpg" : item.thumbnail ?? '', width: 80, height: 80, fit: BoxFit.cover, radius: 5),

              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: AppColor().primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Icon(_getTypeIcon(item.homeworkFileType), color: AppColor().primaryColor),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.homeworkTitle ?? "",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontMedium,
                        fontSize: AppFontSize(context).normalTextSize,
                        color: AppTheme().textTheme,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_month_rounded, size: 14, color: AppColor().secondaryText),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('EEEE d MMMM, y', locale).format(DateFormat("yyyy-MM-dd").parse(item.homeworkDueDate ?? "")),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                            fontFamily: AppFontStyle().fontRegular,
                            letterSpacing: 0,
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 20, color: AppTheme().borderTheme, thickness: 1),
                    Row(
                      mainAxisAlignment: isOverdue ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                      children: [
                        if (isOverdue)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColor().dangerColor.withOpacity(0.1),
                            ),
                            child: Text(
                              'expired'.tr,
                              style: TextStyle(
                                fontSize: AppFontSize(context).subNormalSize,
                                color: AppColor().dangerColor.withOpacity(.8),
                                fontFamily: AppFontStyle().fontRegular,
                                letterSpacing: 0,
                              ),
                            ),
                          ),
                        InkWell(
                          onTap: () {
                            // Navigate to the detail screen and pass the homework data
                            Get.toNamed(
                              '/student/classsroom/homework/detail',
                              arguments: item, // This passes the JSON data to the next screen
                            );
                          },
                          borderRadius: BorderRadius.circular(5),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2), // Increases touch area
                            child: Row(
                              children: [
                                Text(
                                  'view_detail'.tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize - 1,
                                    color: AppColor().secondaryColor,
                                    fontFamily: AppFontStyle().fontRegular,
                                    letterSpacing: 0,
                                  ),
                                ),
                                const SizedBox(width: 2),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: AppColor().secondaryColor,
                                  size: 12,
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

IconData _getTypeIcon(String? status) {
  switch (status?.toLowerCase()) {
    case 'audio':
      return Icons.multitrack_audio_rounded;
    case 'youtube':
      return Icons.play_circle_fill_rounded;
    case 'image':
      return Icons.image_rounded;
    default:
      return Icons.description_rounded;
  }
}
