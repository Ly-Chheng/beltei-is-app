import 'package:beltei_is_app/controllers/accounts/student/studyResult/study_result_controller.dart';
import 'package:beltei_is_app/models/accounts/student/studyResult/academic_year_model.dart';
import 'package:beltei_is_app/models/accounts/student/studyResult/grade_level_model.dart';
import 'package:beltei_is_app/models/accounts/student/studyResult/study_program_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:get/get.dart';

import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';

class StudentStudyResultScreen extends StatefulWidget {
  const StudentStudyResultScreen({super.key});

  @override
  State<StudentStudyResultScreen> createState() => _StudentStudyResultScreenState();
}

class _StudentStudyResultScreenState extends State<StudentStudyResultScreen> {
  final globalCon = Get.put(GlobalController());
  final resultCon = Get.put(StudentStudyResultController());

  final Color primaryBlue = AppColor().primaryColor;
  final Color borderColor = AppColor().primaryColor;

  @override
  void initState() {
    super.initState();
    resultCon.fetchAcademicYear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // this is the app bar of the screen
      appBar: customAppBar(title: "study_result".tr, context: context),

      // this is the body of the screen
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
        child: Column(
          children: [
            // this is the label warning
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 243, 219),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color.fromARGB(255, 253, 215, 65),
                  width: 1,
                ),
              ),
              child: Row(children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: const Color.fromARGB(255, 186, 151, 8),
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'please_complete_step_before_submit'.tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).subNormalSize,
                          color: const Color.fromARGB(255, 186, 151, 8),
                          fontFamily: AppFontStyle().fontMedium,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ]),
            ),

            /// 1️⃣ ជំហានទី ១ ៖ ឆ្នាំសិក្សា
            Obx(() => _buildStepCard(
                  stepNumber: "one".tr,
                  title: "${"step_1".tr} ៖ ${"academic_year".tr}",
                  subtitle: "academic_year_description".tr,
                  isLocked: false,
                  child: _buildSelectionButtons(
                    items: resultCon.academicYearList.value.data ?? [],
                    selectedValue: resultCon.selectedYear.value,
                    onTap: (val) => resultCon.selectYear(val),
                  ),
                )),

            /// 2️⃣ ជំហានទី ២ ៖ កម្មវិធីសិក្សា
            Obx(() {
              final isLocked = resultCon.selectedYear.isEmpty;
              return _buildStepCard(
                  stepNumber: "two".tr,
                  title: "${"step_2".tr} ៖ ${"program".tr}",
                  subtitle: "program_description".tr,
                  isLocked: isLocked,
                  child: _buildLoadingOrNoDataMessage(
                    context: context,
                    isLoading: resultCon.programIsLoading.value,
                    isHaveMessage: resultCon.errorMessageProgram.value.isNotEmpty,
                    message: resultCon.errorMessageProgram.value,
                    child: _buildSelectionButtons(
                      items: resultCon.studyProgramList.value.data ?? [],
                      selectedValue: resultCon.selectedProgram.value,
                      onTap: (val) => resultCon.selectProgram(val),
                    ),
                  ));
            }),

            /// 3️⃣ ជំហានទី ៣ ៖ ថ្នាក់/កម្រិត
            Obx(() {
              final isLocked = resultCon.selectedProgram.isEmpty;
              return _buildStepCard(
                stepNumber: "three".tr,
                title: "${"step_3".tr} ៖ ${"grade".tr}",
                subtitle: "grade_description".tr,
                isLocked: isLocked,
                child: _buildLoadingOrNoDataMessage(
                  context: context,
                  isLoading: resultCon.gradeLevelIsLoading.value,
                  isHaveMessage: resultCon.errorMessageGradeLevel.value.isNotEmpty,
                  message: resultCon.errorMessageGradeLevel.value,
                  child: _buildSelectionButtons(
                    items: resultCon.gradeLevelList.value.data ?? [],
                    selectedValue: resultCon.selectedGrade.value,
                    onTap: (val) => resultCon.selectGrade(val),
                  ),
                ),
              );
            }),

            /// 4️⃣ ជំហានទី ៤ ៖ ខែ/វគ្គសិក្សា
            Obx(() {
              final isLocked = resultCon.selectedGrade.isEmpty;
              return _buildStepCard(
                stepNumber: "four".tr,
                title: "${"step_4".tr} ៖ ${"month_terms".tr}",
                subtitle: "month_terms_description".tr,
                isLocked: isLocked,
                child: _buildGridButtons(
                  items: resultCon.months,
                  selectedValue: resultCon.selectedMonth.value,
                  onTap: (val) => resultCon.selectMonth(val),
                ),
              );
            }),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(top: 16, left: 16, right: 16, bottom: MediaQuery.of(context).padding.bottom),
        color: Colors.white,
        child: Obx(() {
          final isReady = resultCon.isAllSelected;
          return ElevatedButton(
            onPressed: isReady ? () => Get.toNamed('/student/classsroom/study_result/detail') : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              disabledBackgroundColor: primaryBlue.withOpacity(0.5),
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.menu_book_rounded, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(
                  'show_result'.tr,
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontMedium,
                    fontSize: AppFontSize(context).descriptionLargeSize - 1,
                    color: Colors.white,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ==================================
  // CUSTOM LOADING AND NO DATA MESSAGE
  // ==================================
  Widget _buildLoadingOrNoDataMessage({
    required BuildContext context,
    required bool isLoading,
    required bool isHaveMessage,
    required String message,
    required Widget child,
  }) {
    return isLoading
        ? Center(
            child: Text('refreshing_data'.tr,
                style: TextStyle(
                  color: AppColor().primaryColor,
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontRegular,
                )),
          )
        : isHaveMessage
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info_outline_rounded, color: AppColor().secondaryText, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    message,
                    style: TextStyle(
                      color: AppColor().secondaryText,
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                    ),
                  ),
                ],
              )
            : child;
  }

  // ==========================
  // CUSTOM COMPONENTS BUILDERS
  // ==========================
  Widget _buildStepCard({
    required String stepNumber,
    required String title,
    required String subtitle,
    required bool isLocked,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isLocked ? Colors.grey.shade200 : borderColor,
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ផ្នែកចំណងជើងខាងលើ (Header Row)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // រង្វង់លេខជំហាន
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: isLocked ? Colors.grey.shade400 : primaryBlue,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    stepNumber,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: AppFontSize(context).subNormalSize,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // អក្សរចំណងជើង និងពិពណ៌នា
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: isLocked ? Colors.grey.shade400 : Colors.black87,
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontMedium,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: isLocked ? Colors.grey.shade300 : AppColor().secondaryText,
                        fontSize: AppFontSize(context).subNormalSize,
                        fontFamily: AppFontStyle().fontRegular,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
              // សញ្ញារូបសោរ 🔒 នៅខាងស្តាំដៃ
              if (isLocked)
                Icon(
                  Icons.lock,
                  size: 18,
                  color: primaryBlue.withOpacity(0.8),
                ),
            ],
          ),
          const SizedBox(height: 16),
          // ប៊ូតុងជម្រើសខាងក្នុង
          Opacity(
            opacity: isLocked ? 0.4 : 1.0,
            child: IgnorePointer(
              ignoring: isLocked,
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  // ========================
  // SELECTION BUTTONS
  // ========================
  Widget _buildSelectionButtons({
    required List<dynamic> items,
    required String selectedValue,
    required ValueChanged<String> onTap,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        String itemValue;
        String itemLabel;

        if (item is Data) {
          itemValue = item.yearId ?? '';
          itemLabel = item.yearLabel ?? itemValue;
        } else if (item is ProgramData) {
          itemValue = item.schoolLevelId ?? '';
          itemLabel = item.schoolLevel ?? itemValue;
        } else if (item is GradeLevelData) {
          itemValue = item.gradeLevelid ?? '';
          itemLabel = item.gradeLevel ?? itemValue;
        } else {
          itemValue = item.toString();
          itemLabel = item.toString();
        }

        final isSelected = selectedValue == itemValue;

        return GestureDetector(
          onTap: () => onTap(itemValue),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? primaryBlue : Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? primaryBlue : Colors.grey.shade400,
                width: 1,
              ),
            ),
            child: Text(
              itemLabel,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: AppFontSize(context).subNormalSize,
                fontFamily: isSelected ? AppFontStyle().fontMedium : AppFontStyle().fontRegular,
                letterSpacing: 0,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  /// =========================
  /// Month Term Selection
  /// =========================
  Widget _buildGridButtons({
    required List<String> items,
    required String selectedValue,
    required ValueChanged<String> onTap,
  }) {

    final double buttonWidth = (MediaQuery.of(context).size.width - 32 - 58.4) / 4;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        final isSelected = selectedValue == item;
        return GestureDetector(
          onTap: () => onTap(item),
          child: Container(
            width: buttonWidth,
            height: 36,
            decoration: BoxDecoration(
              color: isSelected ? primaryBlue : Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? primaryBlue : Colors.grey.shade400,
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                item,
                style: TextStyle(
                  fontSize: AppFontSize(context).subNormalSize,
                  color: isSelected ? Colors.white : Colors.black87,
                  fontFamily: isSelected ? AppFontStyle().fontMedium : AppFontStyle().fontRegular,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
