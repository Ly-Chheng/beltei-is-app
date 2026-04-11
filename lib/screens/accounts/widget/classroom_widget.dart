import 'package:beltei_is_app/controllers/accounts/others/student_classroom_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/others/student_classroom_model.dart';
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
    return Scaffold(
        appBar: customAppBar(title: 'classroom'.tr, context: context),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "welcome_back".tr,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: AppFontSize(context).subNormalSize,
                        fontFamily: AppFontStyle().fontRegular,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "please_select_class".tr,
                      style: TextStyle(
                        color: Color(0xFF2D3436),
                        fontSize: AppFontSize(context).descriptionLargeSize,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppFontStyle().fontMedium,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.2,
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
    // Define Soft Pastel Palette AND Background Image Path
    Color bgColor;
    Color textColor;

    switch (classItem.mainProgram) {
      case "GED":
        bgColor = const Color(0xFF0181CA).withOpacity(0.1);
        textColor = const Color(0xFF01579B);
        break;

      case "ESL":
        bgColor = const Color(0xFFFFA500).withOpacity(0.1);
        textColor = const Color(0xFFE65100);
        break;

      case "CSL":
        bgColor = const Color(0xFFFF0000).withOpacity(0.1);
        textColor = const Color(0xFFC62828);
        break;

      case "ECSL":
        bgColor = const Color(0xFFFFA500).withOpacity(0.1);
        textColor = const Color(0xFFE65100);
        break;

      case "IMA":
        bgColor = const Color(0xFFBAA30B).withOpacity(0.1);
        textColor = const Color(0xFF827717);
        break;

      case "TOEFL":
        bgColor = const Color(0xFF808080).withOpacity(0.1);
        textColor = const Color(0xFF424242);
        break;

      default:
        bgColor = const Color(0xFFF5F5F5);
        textColor = const Color(0xFF616161);
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        child: Stack(
          children: [
            Positioned(
              right: -20,
              top: -25,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white.withOpacity(0.4),
              ),
            ),

            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: () {
                  globalCon.classId.value = classItem.classId ?? '';
                  Get.toNamed('/student/classsroom/class_schedule');
                }),
              ),
            ),

            // 3. The Content (Text and Icons)
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.school_rounded, color: textColor, size: 20),
                    ),
                    const SizedBox(height: 12),
                    Spacer(),
                    // Program Label
                    Text(
                      classItem.mainProgram ?? 'N/A',
                      style: TextStyle(
                        color: textColor.withOpacity(0.8),
                        fontFamily: AppFontStyle().fontRegular,
                        fontSize: AppFontSize(context).subNormalSize,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Class Name
                    Text(
                      classItem.className ?? 'N/A',
                      style: TextStyle(
                        color: textColor,
                        fontSize: AppFontSize(context).descriptionLargeSize,
                        fontFamily: AppFontStyle().fontBold,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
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
