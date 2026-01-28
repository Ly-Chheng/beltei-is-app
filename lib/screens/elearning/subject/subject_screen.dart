import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/elearning/subject/subject_controller.dart';
import 'package:beltei_is_app/models/elearning/subject/subject_model.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/screens/elearning/lessons/lesson_screen.dart';
import 'package:beltei_is_app/screens/elearning/payment/buy_course_screen.dart';
import 'package:beltei_is_app/screens/elearning/subject/widget/subject_screen_loading_widget.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_confirm_diolog.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class SubjectScreen extends StatefulWidget {
  final String title;
  final int gradeLevelId;
  final bool isPaid;
  const SubjectScreen({
    super.key,
    required this.title,
    required this.gradeLevelId,
    required this.isPaid,
  });

  @override
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen> {
  final _subjectController = Get.put(SubjectController());
  final accessToken = GlobalConfig.accessToken;

  // INIT STATE
  @override
  void initState() {
    super.initState();
    _subjectController.fetchSubject(widget.gradeLevelId);
  }

  // FUNTION HANDLE REFRESH
  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    _subjectController.fetchSubject(widget.gradeLevelId);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;

    return Scaffold(
      /// APPBAR SECTION
      appBar: customAppBar(title: widget.title, context: context),

      // BODY SECTION
      body: Obx(() {
        final data = _subjectController.subjectList.value.data;
        final statusCode = _subjectController.subjectList.value.code;

        if (data == null) return statusCode == 404 ? noDataWidget(context) : subjectsLoadingWidget(isTablet, context);
        final visibleSubjects = data.where((e) => e.visible == 1).toList();
        bool allInvisible = data.every((e) => e.visible == 0);
        bool hasAnyCourse = visibleSubjects.any((e) => (e.subjects as List).isNotEmpty);

        if (allInvisible) return noDataWidget(context);
        if (!hasAnyCourse) return noDataWidget(context);

        // SUB CATEGORY SECTION
        return RefreshIndicator(
          onRefresh: () => _refresh(),
          backgroundColor: AppColor().primaryColor,
          color: AppColor().lightCard,
          strokeWidth: 3,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: isTablet ? 12 : 8),
            children: [
              ...data.asMap().entries.map((entry) {
                final index = entry.key;
                final subject = entry.value;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: index != 0
                                ? 10
                                : subject.visible != 0
                                    ? 10
                                    : 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // SUBJECT TITLE
                            if (subject.visible != 0)
                              Expanded(
                                child: Padding(
                                    padding: EdgeInsets.all(subject.visible != 0 ? 10 : 0),
                                    child: Row(
                                      children: [
                                        Icon(Icons.menu_book_rounded, color: AppColor().infoColor, size: 20),
                                        SizedBox(width: 10),
                                        Flexible(
                                          child: Text("${subject.subTypeTitle}",
                                              style: TextStyle(
                                                fontSize: AppFontSize(context).descriptionLargeSize - 1,
                                                fontFamily: AppFontStyle().fontMedium,
                                                color: AppColor().infoColor,
                                              )),
                                        ),
                                      ],
                                    )),
                              ),

                            // SUBJECT BUTTON ""BUY NOW""
                            if (index == 0 && subject.isExtra == false && widget.isPaid == false && subject.visible == 1)
                              GestureDetector(
                                  onTap: () {
                                    if (accessToken == null) {
                                      customConfirmDiolog(
                                        context: context,
                                        subTitle: 'please_login_first'.tr,
                                        title: 'signin'.tr,
                                        icons: Icons.login,
                                        color: AppColor().dangerColor,
                                        onTapConfirm: () async {
                                          Get.back();
                                          Get.to(() => SignInScreen(fromMyLearning: true));
                                        },
                                      );
                                    } else {
                                      Get.to(BuyCourseScreen(
                                        subjects: subject.subjects ?? [],
                                        courseTitle: widget.title,
                                        gradeLevelId: widget.gradeLevelId,
                                      ));
                                    }
                                  },
                                  child: Container(
                                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                                      decoration: BoxDecoration(
                                        color: AppColor().primaryColor.withOpacity(.1),
                                        border: Border.all(color: AppColor().primaryColor.withOpacity(.3), width: 1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(Icons.shopping_cart, color: AppColor().primaryColor, size: 20),
                                          SizedBox(width: 10),
                                          Text('enroll_now'.tr,
                                              style: TextStyle(
                                                fontSize: AppFontSize(context).normalTextSize,
                                                fontFamily: AppFontStyle().fontMedium,
                                                color: AppColor().primaryColor,
                                              ))
                                        ],
                                      ))),
                          ],
                        )),
                    if (subject.visible != 0)
                      ...subject.subjects!.map((sub) {
                        return _subjectListWidget(context, sub, widget.isPaid, widget.gradeLevelId, widget.title, subject.isExtra ?? false);
                      })
                  ],
                );
              }),
              SizedBox(height: 100),
            ],
          ),
        );
      }),
    );
  }
}

// SUBJECT CARD LIST
Widget _subjectListWidget(BuildContext context, Subjects sub, bool isPaid, int gradeLevelId, String gradeLevelTitle, bool isExtra) {
  final subjectController = Get.put(SubjectController());
  return GestureDetector(
    onTap: () => Get.to(LessonScreen(
      courseTitle: sub.title ?? '',
      courseId: sub.id ?? 1,
      enrolled: isPaid,
      isExtra: isExtra,
      isFavorite: sub.isFavorite ?? false,
    ))?.then((_) {
      subjectController.fetchSubject(gradeLevelId);
    }),
    child: Container(
      padding: EdgeInsets.only(right: 15),
      margin: EdgeInsets.only(bottom: 7),
      decoration: BoxDecoration(
          border: Border.all(
            color: AppTheme().borderTheme,
            width: 1,
          ),
          color: AppTheme().cardTheme,
          borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          customImageView(
            imageUrl: sub.image.toString(),
            width: context.isTablet ? 200 : 140,
            height: context.isTablet ? 110 : 80,
            radius: 5,
            borderRadius: 5,
            fit: BoxFit.fill,
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sub.title.toString(),
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppTheme().textTheme,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2),
                SizedBox(height: isPaid ? 8 : 0),
                if (isPaid && !isExtra)
                  LinearPercentIndicator(
                    // percent: double.parse('20') / 100,
                    percent: double.parse(sub.progress.toString()) / 100,
                    barRadius: const Radius.circular(10),
                    progressColor: AppColor().primaryColor,
                    padding: EdgeInsets.only(right: 20),
                    lineHeight: 7.0,
                    animation: true,
                    trailing: Text(
                      sub.completed.toString(),
                      style: TextStyle(
                        fontSize: AppFontSize(context).subNormalSize,
                        color: AppTheme().textTheme,
                        fontFamily: AppFontStyle().fontMedium,
                      ),
                    ),
                    backgroundColor: AppColor().primaryColor.withOpacity(0.2),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
