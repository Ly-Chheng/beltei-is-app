import 'package:beltei_is_app/controllers/accounts/student/examSchedule/student_exam_schedule_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/student/examSchedule/student_exam_schedule_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/pdf_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart' hide Data;
import 'package:intl/intl.dart';

class ParentExamScheduleScreen extends StatefulWidget {
  const ParentExamScheduleScreen({super.key});

  @override
  State<ParentExamScheduleScreen> createState() => _ParentExamScheduleScreenState();
}

class _ParentExamScheduleScreenState extends State<ParentExamScheduleScreen> {
  final studentExamScheduleCon = Get.put(StudentExamScheduleController());
  final globalCon = Get.put(GlobalController());
  @override
  void initState() {
    super.initState();
    final accountId = GetStorage().read('accountId');
    if (accountId == 0) {
      studentExamScheduleCon.fetchStudentExamSchedule(globalCon.schoolId.value, globalCon.gradeLevelId.value, 1);
    } else {
      studentExamScheduleCon.fetchParentExamSchedule(globalCon.schoolId.value, globalCon.gradeLevelId.value, 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar(title: 'exam_schedule'.tr, context: context),
        body: Obx(() {
          final data = studentExamScheduleCon.studentExamSchedule.value.data;
          final statusCode = studentExamScheduleCon.studentExamSchedule.value.code;
          final isLoading = studentExamScheduleCon.isLoading.value;

          if (isLoading && data == null) return loadingWidget(context);
          if (statusCode != 200 || data == null || data.isEmpty) return noDataWidget(context);

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return _buildModernClassCard(item);
            },
          );
        }));
  }

  // ========================
  // EXAM SCHEDULE CARD
  // ========================
  Widget _buildModernClassCard(Data itemData) {
    final locale = Get.locale == const Locale('km', 'KM')
        ? 'km_KH'
        : Get.locale == const Locale('en', 'US')
            ? 'en_US'
            : 'zh_CN';
    return GestureDetector(
      onTap: () => Get.to(() => PdfViewWidget(pdfUrl: itemData.pdfFile ?? '', title: 'exam_schedule'.tr)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppTheme().cardTheme,
          borderRadius: BorderRadius.circular(20),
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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: AppColor().primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(Icons.calendar_month_sharp, color: AppColor().primaryColor),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          itemData.title ?? "",
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontMedium,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppTheme().textTheme,
                            letterSpacing: 0,
                          ),
                        ),
                        Divider(height: 20, color: AppTheme().borderTheme, thickness: 1),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('EEEE d MMMM, y', locale).format(DateFormat("dd-MM-yyyy").parse(itemData.date ?? "")),
                              style: TextStyle(
                                fontSize: AppFontSize(context).smallSize + 1,
                                color: Colors.grey.shade500,
                                fontFamily: AppFontStyle().fontRegular,
                                letterSpacing: 0,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Icon(Icons.arrow_forward_ios_rounded, color: AppColor().secondaryText, size: 12),
                              ],
                            ),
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
      ),
    );
  }
}
