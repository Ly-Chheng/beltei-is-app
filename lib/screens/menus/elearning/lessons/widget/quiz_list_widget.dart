import 'package:beltei_is_app/controllers/elearning/lessons/video_controller.dart';
import 'package:beltei_is_app/controllers/elearning/quizzes/quiz_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_lesson_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/lessons/widget/lesson_list_widget.dart';
import 'package:beltei_is_app/screens/menus/elearning/lessons/widget/quiz_instruction.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/question_screen.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quiz_review_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_confirm_diolog.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ExerciseListWiget extends StatefulWidget {
  final String subjectTitle;
  final int subjectId;
  final bool enrolled;
  final List<QuizLessonData> quizLessonList;
  const ExerciseListWiget({super.key, required this.subjectTitle, required this.subjectId, required this.enrolled, required this.quizLessonList});

  @override
  State<ExerciseListWiget> createState() => _ExerciseListWigetState();
}

class _ExerciseListWigetState extends State<ExerciseListWiget> {
  final quizCon = Get.put(QuizController());
  final videoController = Get.put(VideoController());

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      quizCon.fetchQuizLesson(widget.subjectId, videoController.pageQuiz.value).then((_) {
        final quizData = quizCon.quizLessonList.value.data;
        final storage = GetStorage();
        storage.read('quiz_instruction');
        // storage.remove('quiz_instruction');
        if (quizData != null && quizData.isNotEmpty) {
          if (storage.read('quiz_instruction') == null) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => QuizInstruction(),
            );
          }
        }
      });
    });

    super.initState();
  }

  // @guide : Handle ask to do quiz
  void _handleAskToDoQuiz(int quizLessonId, BuildContext context, String lessonTitle) {
    customConfirmDiolog(
      context: context,
      title: '',
      subTitle: "ask_to_do_quiz".tr,
      icons: Icons.warning_rounded,
      color: AppColor().warningColor,
      onTapConfirm: () => _handleNavigateToQuestionScreen(quizLessonId, context, lessonTitle),
      onTapCancel: () => Get.back(),
    );
  }

  void _handleNavigateToQuestionScreen(int quizLessonId, BuildContext context, String lessonTitle) {
    Get.back();
    videoController.pauseVideo();
    Get.to(QuestionScreen(
      quizLessonId: quizLessonId,
      subjectTitle: widget.subjectTitle,
      lessonTitle: lessonTitle,
    ));
  }

  void _handleReviewQuiz(int quizLessonId) {
    videoController.pauseVideo();
    Get.to(QuizReviewScreen(quizLessonId: quizLessonId));
  }

  // LIST OF EXERCISES
  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    quizCon.fetchQuizLesson(widget.subjectId, videoController.pageQuiz.value);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Obx(() {
      final quizLessonList = quizCon.quizLessonList.value.data ?? [];
      if (quizLessonList.isEmpty) return noDataWidget(context);
      return NotificationListener<ScrollEndNotification>(
        onNotification: (notification) {
          if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 50) {
            if (videoController.pageQuiz.value >= int.parse(quizCon.quizLessonList.value.meta!.total.toString())) {
              videoController.isLoadingMore.value = false;
            } else {
              videoController.pageQuiz.value += 10;
              videoController.isLoadingMore.value = true;
            }
            quizCon.fetchQuizLesson(widget.subjectId, videoController.pageQuiz.value);
          }
          return false;
        },
        child: RefreshIndicator(
          onRefresh: () => _refresh(),
          backgroundColor: AppColor().primaryColor,
          color: AppColor().lightCard,
          strokeWidth: 3,
          child: ListView(children: [
            ...widget.quizLessonList.map((item) {
              return Opacity(
                opacity: widget.enrolled ? 1 : 0.5,
                child: Container(
                  margin: EdgeInsets.only(top: 5, left: 5, right: 5),
                  decoration: BoxDecoration(
                    color: AppTheme().cardTheme,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                        offset: Offset(2, 2),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme().cardTheme,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      shadowColor: Colors.transparent,
                      overlayColor: Colors.transparent,
                    ),
                    onPressed: !widget.enrolled
                        ? () {}
                        : item.status == 'completed'
                            ? () => _handleReviewQuiz(item.lessonId ?? 1)
                            : () => _handleAskToDoQuiz(item.lessonId ?? 1, context, item.lessonTitle ?? ''),
                    child: Row(
                      children: [
                        //* Icons thumbnail
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: customImageView(
                            imageUrl: 'https://cdn-icons-png.freepik.com/256/11506/11506117.png?uid=R122625384&ga=GA1.1.1654083419.1739779012&semt=ais_hybrid',
                            width: isTablet ? 60 : 50,
                            height: isTablet ? 60 : 50,
                          ),
                        ),
                        //* Lesson details
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                //* lesson Title
                                Row(
                                  children: [
                                    Text(
                                      item.lessonTitle ?? "No Title",
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontMedium,
                                        fontSize: AppFontSize(context).normalTextSize,
                                        color: AppTheme().textTheme,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    //* totalQuestion
                                    Text(
                                      '${item.totalQuestion.toString()} ${'questions'.tr}',
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontMedium,
                                        fontSize: AppFontSize(context).subNormalSize,
                                        color: AppColor().secondaryText,
                                      ),
                                    ),

                                    SizedBox(width: 12),
                                    if (item.status == 'completed') Icon(Icons.check, color: AppColor().successColor, size: 18),
                                    SizedBox(width: 3),
                                    if (item.status == 'completed')
                                      Text(
                                        'completed'.tr,
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontMedium,
                                          fontSize: AppFontSize(context).subNormalSize,
                                          color: AppColor().successColor,
                                        ),
                                      ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                        //* Icon Locked
                        if (widget.enrolled == false)
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Icon(Icons.lock_rounded, size: 18, color: AppColor().secondaryText),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (videoController.isLoadingMore.value) videoLoadMoreData(context),
          ]),
        ),
      );
    });
  }
}
