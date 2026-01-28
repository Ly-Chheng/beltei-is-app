import 'package:beltei_is_app/controllers/elearning/gradeLevel/grade_level_controller.dart';
import 'package:beltei_is_app/screens/elearning/grade/widget/grade_level_loading_widget.dart';
import 'package:beltei_is_app/screens/elearning/subject/subject_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// SCREEN
class GradeLevelScreen extends StatefulWidget {
  final int categoryId;
  final String title;
  const GradeLevelScreen({
    super.key,
    required this.categoryId,
    required this.title,
  });

  @override
  State<GradeLevelScreen> createState() => _GradeLevelScreenState();
}

class _GradeLevelScreenState extends State<GradeLevelScreen> {
  /// MANAGR CONTROLLER
  final subCategoriesController = Get.put(GradeLevelController());

  /// INIT STATE
  @override
  void initState() {
    super.initState();
    subCategoriesController.fetchGradeLevel(widget.categoryId);
  }

  /// FUNTION HANDLE REFRESH
  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    subCategoriesController.fetchGradeLevel(widget.categoryId);
  }

  /// RENDER CONTEXT
  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Scaffold(
      /// APPBAR SECTION
      appBar: customAppBar(title: widget.title, context: context),

      /// BODY SECTION
      body: Obx(() {
        /// subcate data
        final subcateData = subCategoriesController.subCategories.value.data;
        final statusCode = subCategoriesController.subCategories.value.code;

        return subcateData == null
            ? statusCode == 404
                ? noDataWidget(context)
                : subcategoriesLoadingWidget(isTablet, context)
            : SafeArea(
                child: RefreshIndicator(
                  onRefresh: _refresh,
                  backgroundColor: AppColor().primaryColor,
                  color: AppColor().lightCard,
                  strokeWidth: 3,
                  child: ListView(
                    shrinkWrap: false,
                    padding: EdgeInsets.all(isTablet ? 12 : 8),
                    children: [
                      // SUB CATEGORY SECTION
                      ...subcateData.map((subCategory) {
                        return Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppTheme().borderTheme),
                            boxShadow: [
                              BoxShadow(
                                color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                                offset: Offset(2, 2),
                                blurRadius: 5,
                              )
                            ],
                            color: AppTheme().cardTheme,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              // SUB CATEGORY SECTION
                              Container(
                                padding: EdgeInsets.only(bottom: 10),
                                margin: EdgeInsets.only(bottom: 7),
                                decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(color: AppTheme().borderTheme, width: 1)),
                                  color: AppTheme().cardTheme,
                                ),
                                child: Row(
                                  children: [
                                    customImageView(
                                      imageUrl: subCategory.subProImage ?? '',
                                      width: isTablet ? 100 : 70,
                                      height: isTablet ? 140 : 100,
                                      radius: 5,
                                      borderRadius: 5,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(width: 50),

                                    // TITLE
                                    Expanded(
                                      child: Text(
                                        subCategory.subPro.toString(),
                                        style: TextStyle(
                                          fontSize: AppFontSize(context).descriptionLargeSize,
                                          fontFamily: AppFontStyle().fontMedium,
                                          color: AppColor().infoColor,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// MAP SUB CATEGORY COURSES
                              ...subCategory.courses!.map((course) {
                                return GestureDetector(
                                  onTap: () => Get.to(() => SubjectScreen(
                                        title: course.title.toString(),
                                        gradeLevelId: course.id ?? 1,
                                        isPaid: course.paid ?? false,
                                      )),
                                  child: Container(
                                    margin: EdgeInsets.only(bottom: 7),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppTheme().borderTheme,
                                        width: 1,
                                      ),
                                      color: AppTheme().cardTheme,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        customImageView(
                                          imageUrl: course.images ?? '',
                                          width: isTablet ? 200 : 140,
                                          height: isTablet ? 110 : 80,
                                          radius: 5,
                                          borderRadius: 5,
                                          fit: BoxFit.fill,
                                        ),
                                        SizedBox(width: isTablet ? 30 : 20),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Text(
                                                  course.title.toString(),
                                                  style: TextStyle(
                                                    fontSize: AppFontSize(context).normalTextSize,
                                                    fontFamily: AppFontStyle().fontMedium,
                                                    color: AppTheme().textTheme,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 3),
                                              course.paid == false && (course.scholarship == false || course.scholarship == null)
                                                  ? SizedBox()
                                                  : course.paid == true && course.scholarship == false
                                                      ? badgeStatus(context, true)
                                                      : badgeStatus(context, false)
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        );
                      }),
                      SizedBox(height: 12),
                    ],
                  ),
                ),
              );
      }),
    );
  }

  // BADGE STATUS
  Widget badgeStatus(BuildContext context, bool isPaid) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isPaid ? AppColor().successColor10 : AppColor().warningColor10,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        isPaid ? 'paid'.tr : 'scholarship'.tr,
        style: TextStyle(
          fontSize: AppFontSize(context).subNormalSize,
          fontFamily: AppFontStyle().fontRegular,
          color: isPaid ? AppColor().successColor : AppColor().warningColor,
        ),
      ),
    );
  }
}
