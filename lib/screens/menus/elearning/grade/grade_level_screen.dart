import 'package:beltei_is_app/controllers/elearning/gradeLevel/grade_level_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/gradeLevel/grade_level_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/subject/subject_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// SCREEN
class GradeLevelScreen extends StatefulWidget {
  final int programId;
  final String title;
  const GradeLevelScreen({
    super.key,
    required this.programId,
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
    Get.find<GradeLevelController>().fetchGradeLevel(widget.programId);
  }

  /// FUNTION HANDLE REFRESH
  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    subCategoriesController.fetchGradeLevel(widget.programId);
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
        final subcateData = subCategoriesController.gradeLevelList.value.data;
        final statusCode = subCategoriesController.gradeLevelList.value.code;

        if (subCategoriesController.isLoading.value && subcateData == null) return loadingWidget(context);
        if (statusCode == 404 || subcateData == null || subcateData.isEmpty) return noDataWidget(context);

        return RefreshIndicator(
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
                    color: AppTheme().cardTheme,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // SUB CATEGORY SECTION
                      _buildHeaderTitle(context, subCategory.subProImage ?? '', subCategory.subPro.toString()),

                      /// MAP SUB CATEGORY COURSES
                      ...subCategory.courses!.map((course) {
                        return _buildCourses(context, course);
                      }),
                    ],
                  ),
                );
              }),
              SizedBox(height: 12),
            ],
          ),
        );
      }),
    );
  }
}

Widget _buildHeaderTitle(BuildContext context, String imageUrl, String title) {
  final isTablet = context.isTablet;
  return Container(
    padding: EdgeInsets.only(bottom: 10),
    margin: EdgeInsets.only(bottom: 7),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: AppTheme().borderTheme, width: 1)),
      color: AppTheme().cardTheme,
    ),
    child: Row(
      children: [
        customImageView(
          imageUrl: imageUrl,
          width: isTablet ? 100 : 60,
          height: isTablet ? 140 : 90,
          radius: 5,
          borderRadius: 5,
          fit: BoxFit.fill,
        ),
        SizedBox(width: 50),

        // TITLE
        Expanded(
          child: Text(
            title,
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
  );
}

Widget _buildCourses(BuildContext context, Courses course) {
  final isTablet = context.isTablet;
  return CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: () => Get.to(() => SubjectScreen(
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
            width: isTablet ? 200 : 130,
            height: isTablet ? 110 : 75,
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
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
