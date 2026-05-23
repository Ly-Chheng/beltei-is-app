import 'package:beltei_is_app/controllers/accounts/others/student_classroom_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/others/student_classroom_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ClassroomScreen extends StatelessWidget {
  const ClassroomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stuClassCon = Get.put(StudentClassroomController());
    final globalCon = Get.put(GlobalController());
    return Scaffold(
        appBar: customAppBar(title: globalCon.menusLabel.value.tr, context: context),
        body: Obx(() {
          final classroom = stuClassCon.studentClass.value.data;
          final statusCode = stuClassCon.studentClass.value.code;
          final isLoading = stuClassCon.isLoading.value;

          if (isLoading && classroom == null) return loadingWidget(context);
          if (statusCode != 200 || classroom == null || classroom.isEmpty) return noDataWidget(context);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, color: AppColor().primaryColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      "please_select_class".tr,
                      style: TextStyle(
                        color: AppColor().secondaryText,
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontMedium,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: classroom.length,
                  itemBuilder: (context, index) {
                    final classItem = classroom[index];
                    return _buildPatternedCard(classItem, context);
                  },
                ),
              ),
            ],
          );
        }));
  }

  Widget _buildPatternedCard(Data classItem, BuildContext context) {
    final globalCon = Get.put(GlobalController());

    Color cardBgColor;

    switch (classItem.mainProgram) {
      case "GED":
        cardBgColor = const Color.fromARGB(255, 66, 168, 212);
        break;

      case "ESL":
      case "ECSL":
        cardBgColor = const Color(0xFFFB923C);
        break;

      case "CSL":
        cardBgColor = const Color(0xFFF87171);
        break;

      case "IMA":
        cardBgColor = const Color(0xFF818CF8);
        break;

      case "TOEFL":
        cardBgColor = const Color(0xFF64748B);
        break;

      default:
        cardBgColor = const Color(0xFF94A3B8);
    }

    if (context.isDarkMode) {
      cardBgColor = AppColor().darkCard;
    }
    return Container(
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned(
              right: -45,
              top: -15,
              child: Icon(Icons.school_rounded, color: Colors.white10, size: 120),
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  splashColor: Colors.white.withOpacity(0.15),
                  highlightColor: Colors.white.withOpacity(0.08),
                  onTap: () {
                    globalCon.classId.value = classItem.classId ?? '';
                    globalCon.schoolId.value = classItem.schoolId ?? '0';
                    globalCon.gradeLevelId.value = classItem.gradeLevelId ?? '0';
                    globalCon.studentId.value = classItem.studentId ?? '0';
                    globalCon.className.value = classItem.className ?? '';

                    if (globalCon.otherRoute.value.isNotEmpty) {
                      Get.toNamed(globalCon.otherRoute.value);
                    } else {
                      Get.toNamed(globalCon.nextRoute.value);
                    }
                  },
                ),
              ),
            ),
            Positioned.fill(
              right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.school_rounded, color: Colors.white, size: 18),
                    ),

                    const Spacer(),

                    Text(
                      classItem.mainProgram ?? 'N/A',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.78),
                        fontFamily: AppFontStyle().fontMedium,
                        fontSize: AppFontSize(context).subNormalSize - 1,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 3),

                    // Class Name
                    Text(
                      classItem.className ?? 'N/A',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppFontSize(context).descriptionLargeSize - 1,
                        fontFamily: AppFontStyle().fontBold,
                        height: 1.2,
                        letterSpacing: 0,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
