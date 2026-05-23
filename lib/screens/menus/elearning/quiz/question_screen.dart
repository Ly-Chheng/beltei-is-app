import 'package:audioplayers/audioplayers.dart';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/elearning/quizzes/quiz_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_question_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/lessons/report_video_screen.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/controller/quiz_custom_controller.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quizType/checkbok.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quizType/matching.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quizType/multiple_choice.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quizType/ordering.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quizType/true_false.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/quiz_result_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/animated_button_widget.dart';
import 'package:beltei_is_app/widgets/audio_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:latext/latext.dart';

class QuestionScreen extends StatefulWidget {
  final int quizLessonId;
  final String subjectTitle;
  final String lessonTitle;
  const QuestionScreen({super.key, required this.quizLessonId, required this.subjectTitle, required this.lessonTitle});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> with TickerProviderStateMixin {
  final quizQuestionCon = Get.put(QuizController());
  final quizCustomCon = Get.put(QuizCustomController());
  final audioController = Get.put(AudioPlayerController());
  final FlutterTts flutterTts = FlutterTts();
  late int questionTotal = 0;
  final accessToken = GlobalConfig.accessToken;
  late AudioPlayer player = AudioPlayer();

  TabController? tabController;
  Map<int, bool> checkedAnswers = {};
  List<String?> userAnswers = [];
  List<String> filledBlanks = [];
  List<String?> droppedAnswers = [];

  List<List<String?>> answersPerQuestion = [];
  List<List<String?>> droppedPerQuestion = [];

  // for answer
  Map<int, dynamic> selectedAnswers = {};

  @override
  void initState() {
    super.initState();

    // Fetch questions and rebuild controller dynamically
    quizQuestionCon.fetchQuizQuestion(widget.quizLessonId).then((_) {
      final totalFromQuestions = quizQuestionCon.quizQuestionList.value.data?.length ?? 0;
      final allQuestions = quizQuestionCon.quizQuestionList.value.data ?? [];
      quizCustomCon.questionLength.value = totalFromQuestions;
      answersPerQuestion = [];
      droppedPerQuestion = [];

      for (var q in allQuestions) {
        if (q.typeId == 6) {
          int blanks = q.options!.first.titleLeft!.split('___').length - 1;

          answersPerQuestion.add(List<String?>.filled(blanks, null));
          droppedPerQuestion.add([]);
        } else {
          answersPerQuestion.add([]);
          droppedPerQuestion.add([]);
        }
      }
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // if (mounted) {
        setState(() {
          questionTotal = totalFromQuestions;
          tabController?.dispose(); // dispose the old one
          tabController = TabController(length: questionTotal, vsync: this);
          tabController?.addListener(() {
            if (!tabController!.indexIsChanging) {
              quizCustomCon.currentIndex.value = tabController!.index;

              audioController.pauseAll();

              final int qIndex = tabController!.index;
              final question = quizQuestionCon.quizQuestionList.value.data![qIndex];

              // --- AUTO SAVE FOR ORDERING ---
              if (question.typeId == 3) {
                final orderingList = question.options;
                if (orderingList != null) {
                  handleSelectAnswer(orderingList, qIndex, 'ordering');
                }
              }

              // --- AUTO SAVE FOR MATCHING ---
              if (question.typeId == 4) {
                final matchedList = question.optionsB;
                if (matchedList != null) {
                  handleSelectAnswer(matchedList, qIndex, 'matching');
                }
              }
            }
          });
        });
        // }
      });
    });
  }

  @override
  void dispose() {
    tabController!.dispose();
    player.dispose();
    super.dispose();
  }

  // HANDLE ON SELECT ANSWER
  void handleSelectAnswer(dynamic selectedAnswer, int questionIndex, String type) {
    if (type == 'checkbox') {
      final currentAnswers = (selectedAnswers[questionIndex] is List) ? List.from(selectedAnswers[questionIndex]) : [];

      if (currentAnswers.contains(selectedAnswer)) {
        currentAnswers.remove(selectedAnswer);
        if (currentAnswers.isEmpty) {
          selectedAnswers.remove(questionIndex);
        } else {
          setState(() => selectedAnswers[questionIndex] = currentAnswers);
        }
      } else {
        currentAnswers.add(selectedAnswer);
        setState(() => selectedAnswers[questionIndex] = currentAnswers);
      }
    } else if (type == 'ordering') {
      if (selectedAnswer is List<Options>) {
        final orderingIDs = selectedAnswer.map((opt) => opt.optionId).toList();
        setState(() => selectedAnswers[questionIndex] = orderingIDs);
      } else if (selectedAnswer is List) {
        final orderingIDs = selectedAnswer.map((item) {
          if (item is Options) return item.optionId;
          if (item is Map && item.containsKey('option_id')) return item['option_id'];
          return item;
        }).toList();
        setState(() => selectedAnswers[questionIndex] = orderingIDs);
      } else {
        setState(() => selectedAnswers[questionIndex] = selectedAnswer);
      }
    } else if (type == 'matching') {
      if (selectedAnswer is Map<String, String>) {
        setState(() {
          selectedAnswers[questionIndex] = selectedAnswer;
        });
      }
    } else {
      // single choice | true false
      setState(() => selectedAnswers[questionIndex] = selectedAnswer);
    }
  }

  // Build response for submitting quiz
  Map<String, dynamic> buildResponse() {
    final questions = quizQuestionCon.quizQuestionList.value.data ?? [];
    final List<Map<String, dynamic>> answersList = [];

    for (int index = 0; index < questions.length; index++) {
      final question = questions[index];
      final questionType = question.typeLabel;
      final questionId = question.questionId;
      final selectedAnswer = selectedAnswers[index];

      if (selectedAnswer == null) continue; // skip unanswered

      dynamic answer;

      switch (questionType) {
        case 'single':
        case 'true_false':
          answer = selectedAnswer;
          break;

        case 'checkbox':
        case 'ordering':
        case 'fill_in_gap':
          answer = (selectedAnswer is List) ? List.from(selectedAnswer) : [selectedAnswer];
          break;

        default:
          answer = selectedAnswer;
      }

      answersList.add({
        'question_id': questionId,
        'type': question.typeId,
        'answer': answer,
      });
    }

    return {
      'duration': "00:00:00", // time in seconds
      'answers': answersList,
    };
  }

  // FIND UNANSWERED QUESTIONS
  List<int> findUnansweredQuestions(Map<int, dynamic> selectedAnswers) {
    List<int> missing = [];
    for (int i = 0; i < quizQuestionCon.quizQuestionList.value.data!.length; i++) {
      if (!selectedAnswers.containsKey(i)) {
        missing.add(i + 1);
      }
    }

    return missing;
  }

  // CHECK MISSING QUESTION
  Future<void> checkMissingQuestion(BuildContext context) async {
    final missing = findUnansweredQuestions(selectedAnswers);
    if (missing.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${"you_not_answered".tr}: ${missing.join(', ')}",
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize + 1,
                fontFamily: AppFontStyle().fontRegular,
              )),
        ),
      );
      return;
    }
    handlePreventSubmit(context, handleSubmitQuiz);
  }

  // SUBMIT QUIZ (example)
  Future<void> handleSubmitQuiz() async {
    showLoadingDialog();
    final quizData = buildResponse();
    await quizQuestionCon.handleSubmitQuiz(quizData);
    if (quizQuestionCon.submitQuiz.value.code == 200) {
      final score = quizQuestionCon.submitQuiz.value.data?.result ?? 0;

      Get.back();
      Get.back();
      Get.to(() => QuizResultScreen(
            score: score,
            totalQuestions: quizCustomCon.questionLength.value,
            quizLessonId: widget.quizLessonId,
          ));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Submit Quiz Fail :(')));
    }
  }

  // CHECK COLOR OF TAB
  Color getTabColor(int index) {
    if (quizCustomCon.currentIndex.value == index) {
      return AppColor().infoColor; // Current Tab
    } else if (!selectedAnswers.containsKey(index)) {
      return AppTheme().disableTheme; // Unanswered
    } else if (!checkedAnswers.containsKey(index)) {
      return AppColor().warningColor;
    } else {
      return checkedAnswers[index]! ? AppColor().successColor : AppColor().dangerColor; // Checked (Correct/Incorrect)
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width / 2 - 24;
    final background = Get.isDarkMode ? Color.fromARGB(255, 47, 48, 48) : Color.fromARGB(255, 245, 251, 255);

    return PopScope(
      canPop: false, // block back press unless we allow manually
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final allowLeave = await handlePreventBack(context);
        if (allowLeave == true) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: background,

        /// APP BAR SECTION
        appBar: appBar(context),

        /// BODY SECTION
        body: Obx(() {
          if (quizQuestionCon.quizQuestionList.value.data == null || quizQuestionCon.quizQuestionList.value.data!.isEmpty || tabController?.length == 0 || questionTotal == 0) return const Center(child: CircularProgressIndicator());
          return Column(
            children: [
              // Progress Section
              questionProgress(),
              const SizedBox(height: 20),
              // Count Question Section
              questionCountScoreSection(),
              SizedBox(height: 5),
              // Question Section
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: List.generate(quizCustomCon.questionLength.value, (index) {
                    final question = quizQuestionCon.quizQuestionList.value.data;
                    if (question == null) return const Center(child: CircularProgressIndicator());
                    return buildQuestionCard(index, question[index], cardWidth);
                  }),
                ),
              ),
            ],
          );
        }),

        /// BOTTOM SECTION
        bottomNavigationBar: Obx(() {
          if (quizQuestionCon.quizQuestionList.value.data == null) return SizedBox.shrink();
          if (quizCustomCon.currentIndex.value + 1 == quizQuestionCon.quizQuestionList.value.data!.length) {
            return SafeArea(
              child: Container(
                margin: EdgeInsets.all(16),
                child: AnimatedButton(
                  onPressed: () => checkMissingQuestion(context),
                  height: 60,
                  borderRadius: 16,
                  shadowDegree: ShadowDegree.dark,
                  shadowColor: Color.fromARGB(255, 0, 109, 163),
                  color: AppColor().infoColor,
                  borderWidth: 0,
                  child: Text(
                    "submit".tr,
                    style: TextStyle(
                      color: AppColor().lightCard,
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
            );
          } else {
            return SizedBox.shrink(); // return empty widget
          }
        }),
      ),
    );
  }

  /// ---------------
  /// APP BAR SECTION
  /// ---------------
  PreferredSizeWidget appBar(BuildContext context) {
    return AppBar(
      toolbarHeight: 50,
      title: Text(widget.lessonTitle,
          style: TextStyle(
            color: AppTheme().textTheme,
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontMedium,
          )),
      backgroundColor: AppTheme().cardTheme,
      automaticallyImplyLeading: true,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppTheme().textTheme),
      actions: [
        IconButton(
          onPressed: () {
            final questionId = quizQuestionCon.quizQuestionList.value.data![quizCustomCon.currentIndex.value].questionId;
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              useSafeArea: true,
              isDismissible: false,
              enableDrag: false,
              builder: (_) {
                return ReportVideoScreen(
                  videoId: widget.quizLessonId,
                  videoTitle: widget.lessonTitle,
                  isLesson: false,
                  questionId: questionId ?? 0,
                  type: 'quiz',
                );
              },
            );
          },
          icon: Icon(Icons.info_outline_rounded),
        ),
        SizedBox(width: 10),
      ],
    );
  }

  /// ----------------
  /// PROGRESS SECTION
  /// ----------------
  Widget questionProgress() {
    return Container(
      color: AppTheme().cardTheme,
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      height: 20,
      child: TabBar(
          controller: tabController,
          dividerColor: Colors.transparent, // divider
          labelPadding: EdgeInsets.only(bottom: 8, left: 2, right: 2),
          indicatorSize: TabBarIndicatorSize.tab,
          isScrollable: false,
          indicator: UnderlineTabIndicator(borderSide: BorderSide.none),
          tabs: List.generate(quizCustomCon.questionLength.value, (index) {
            return Tab(
              child: Container(height: 8, color: getTabColor(index)),
            );
          })),
    );
  }

  /// ----------------------
  /// COUNT QUESTION SECTION
  /// ----------------------
  Widget questionCountScoreSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColor().infoColor10,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColor().infoColor.withOpacity(.5), width: 1),
            ),
            child: Text("${'question_num'.tr} ${quizCustomCon.currentIndex.value + 1} / ${quizCustomCon.questionLength.value}",
                style: TextStyle(
                  color: AppTheme().textTheme,
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontBold,
                )),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColor().warningColor.withOpacity(.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColor().warningColor.withOpacity(.5), width: 1),
            ),
            child: Text("${quizQuestionCon.quizQuestionList.value.data?[quizCustomCon.currentIndex.value].score} ${'score'.tr}",
                style: TextStyle(
                  color: AppTheme().textTheme,
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontBold,
                )),
          )
        ],
      ),
    );
  }

  /// ----------------------
  /// QUESTION CARD SECTION
  /// ----------------------
  Widget buildQuestionCard(int index, Data question, double cardWidth) {
    return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(question.label ?? '',
                style: TextStyle(
                  color: AppTheme().textTheme,
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                )),
            SizedBox(height: 20),

            // Question text
            Container(
              padding: EdgeInsets.all(16),
              alignment: Alignment.center,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColor().warningColor10,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColor().warningColor.withOpacity(.5), width: 1),
              ),
              child: Column(
                children: [
                  question.typeLabel == 'fill_in_gap'
                      ? _questionFillingGap(context, question, index)
                      : Builder(
                          builder: (context) => LaTexT(
                            laTeXCode: Text(question.title ?? '',
                                style: TextStyle(
                                  color: AppTheme().textTheme,
                                  fontSize: AppFontSize(context).normalTextSize + 1,
                                  fontFamily: AppFontStyle().fontRegular,
                                )),
                          ),
                        )
                ],
              ),
            ),
            SizedBox(height: 10),
            if (question.audio != null && question.audio != '')
              PlayerWidget(
                player: player,
                audioUrls: [question.audio ?? ''],
              ),
            if (question.image != null && question.image != '')
              Center(
                child: GestureDetector(
                  onTap: () => showFullScreenImage(question.image.toString(), ''),
                  // onTap: () => Get.to(() => FullScreenImage(imageUrl: question.image.toString(), typeImage: '')),
                  child: customImageView(
                    imageUrl: question.image.toString(),
                    height: 200,
                    width: 200,
                    fit: BoxFit.fill,
                    borderRadius: 8,
                    radius: 8,
                  ),
                ),
              ),
            SizedBox(height: 10),

            Text("${'select_answer'.tr} ៖ ",
                style: TextStyle(
                  color: AppTheme().textTheme,
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                )),
            SizedBox(height: 20),

            // QUIZ TYPE :: MULTIPLE CHOICE
            if (question.typeLabel == 'multiple')
              multipleChoice(context, index, question, handleSelectAnswer, selectedAnswers)

            // QUIZ TYPE :: TRUE FALSE
            else if (question.typeLabel == 'true_false')
              buildTrueFalseButton(context, index, question, handleSelectAnswer, selectedAnswers)

            // QUIZ TYPE :: CHECKBOX
            else if (question.typeLabel == 'checkbox')
              buildCheckbox(context, index, question, handleSelectAnswer, selectedAnswers)

            // QUIZ TYPE :: ORDERING
            else if (question.typeLabel == 'ordering')
              buildOrdering(context, index, question, handleSelectAnswer, selectedAnswers)

            // // QUIZ TYPE :: MATCHING
            else if (question.typeLabel == 'matching')
              buildMatching(context, index, question, handleSelectAnswer, selectedAnswers)

            // QUIZ TYPE :: FILLING GAP
            else if (question.typeLabel == 'fill_in_gap')
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppTheme().cardTheme,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme().borderTheme.withOpacity(.5), width: 2, strokeAlign: BorderSide.strokeAlignInside, style: BorderStyle.solid),
                ),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: question.options!.first.titleRight!.map((option) {
                    // bool isUsed = droppedAnswers.contains(option);
                    bool isUsed = droppedPerQuestion[index].contains(option);

                    return AbsorbPointer(
                      absorbing: isUsed, // Prevent interaction if already used
                      child: Draggable<String>(
                        data: option,
                        feedback: _optionBox(option, dragging: true),
                        childWhenDragging: _optionBox(option, dimmed: true),
                        child: _optionBox(option, dimmed: isUsed),
                      ),
                    );
                  }).toList(),
                ),
              )
            else
              Text('audio'),

            SizedBox(height: 100),
          ],
        ));
  }

  /// ------------------------
  /// OPTION BOX SECTION
  /// ------------------------
  Widget _questionFillingGap(BuildContext context, Data question, questionIndex) {
    List<String?> userAnswers = answersPerQuestion[questionIndex];
    List<String?> droppedAnswers = droppedPerQuestion[questionIndex];
    List<String> textParts = question.options!.first.titleLeft!.split('___');
    if (userAnswers.isEmpty) return SizedBox();
    return Wrap(
      alignment: WrapAlignment.center,
      runAlignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 1,
      runSpacing: 8,
      children: List.generate(textParts.length * 2 - 1, (index) {
        if (index.isEven) {
          int textIndex = index ~/ 2;
          return Text(
            textParts[textIndex],
            style: TextStyle(
              color: AppTheme().textTheme,
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
            ),
          );
        } else {
          // blank
          int blankIndex = index ~/ 2;
          return DragTarget<String>(
            onWillAccept: (data) {
              return true;
            },
            onAccept: (data) {
              setState(() {
                final previousWord = userAnswers[blankIndex];
                if (previousWord != null) {
                  droppedAnswers.remove(previousWord);
                }
                userAnswers[blankIndex] = data;
                droppedAnswers.remove(data);
                droppedAnswers.add(data);
              });
              handleSelectAnswer(userAnswers, questionIndex, 'fill_in_gap');
            },
            builder: (context, candidateData, rejectedData) {
              return GestureDetector(
                onTap: () {
                  if (userAnswers[blankIndex] != null) {
                    setState(() {
                      droppedAnswers.remove(userAnswers[blankIndex]);
                      userAnswers[blankIndex] = null;
                    });
                  }
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme().cardTheme,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppTheme().skeletonbaseColorTheme, width: 1),
                      ),
                      child: Builder(
                        builder: (context) => LaTexT(
                          laTeXCode: Text(userAnswers[blankIndex] ?? "___",
                              style: TextStyle(
                                color: AppTheme().textTheme,
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontMedium,
                                decoration: TextDecoration.none,
                              )),
                        ),
                      ),
                      // Text(
                      //   userAnswers[blankIndex] ?? "___",
                      //   style: TextStyle(
                      //     color: AppTheme().textTheme,
                      //     fontSize: AppFontSize(context).normalTextSize,
                      //     fontFamily: AppFontStyle().fontMedium,
                      //   ),
                      // ),
                    ),
                  ],
                ),
              );
            },
          );
        }
      }),
    );
  }

  /// ------------------------
  /// OPTION BOX SECTION
  /// ------------------------
  Widget _optionBox(String text, {bool dragging = false, bool dimmed = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Opacity(
          opacity: dimmed ? 0.3 : 1,
          child: Container(
            // alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: dimmed
                  ? AppTheme().skeletonbaseColorTheme
                  : dragging
                      ? Colors.amber.shade200
                      : AppTheme().skeletonbaseColorTheme,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme().borderTheme, width: 1),
            ),

            child: Builder(
              builder: (context) => LaTexT(
                laTeXCode: Text(text,
                    style: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                      decoration: TextDecoration.none,
                    )),
              ),
              // Text(
              //   text,
              //   style: TextStyle(
              //     color: AppTheme().textTheme,
              //     fontSize: AppFontSize(context).normalTextSize,
              //     fontFamily: AppFontStyle().fontMedium,
              //     decoration: TextDecoration.none,
              //   ),
              // ),
            ),
          ),
        ),
      ],
    );
  }

  /// ------------------------
  /// PREVIOUS BACK
  /// ------------------------
  Future<bool> handlePreventBack(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
          insetPadding: EdgeInsets.all(0),
          backgroundColor: AppTheme().cardTheme,
          icon: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColor().warningColor.withOpacity(.2),
                  borderRadius: BorderRadius.circular(100),
                ),
                width: 60,
                height: 60,
                child: Icon(Icons.info, size: 38, color: AppColor().warningColor),
              ),
            ],
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
            child: Text(
              'do_you_want_to_quit'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).descriptionLargeSize - 1,
                color: AppColor().secondaryText,
                fontFamily: AppFontStyle().fontRegular,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme().disableTheme,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      "no".tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                        fontFamily: AppFontStyle().fontMedium,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor().warningColor.withOpacity(0.9),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      "yes".tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        color: AppColor().lightCard,
                        fontFamily: AppFontStyle().fontMedium,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  /// ------------------------
  /// PREVENT SUBMISSION
  /// ------------------------
  Future<void> handlePreventSubmit(
    BuildContext context,
    Future<void> Function() handleSubmitQuiz,
  ) async {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
          insetPadding: EdgeInsets.all(0),
          backgroundColor: AppTheme().cardTheme,
          icon: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColor().warningColor.withOpacity(.2),
                  borderRadius: BorderRadius.circular(100),
                ),
                width: 60,
                height: 60,
                child: Icon(Icons.info, size: 38, color: AppColor().warningColor),
              ),
            ],
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
            child: Text(
              'are_you_sure_to_submit'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).descriptionLargeSize - 1,
                color: AppColor().secondaryText,
                fontFamily: AppFontStyle().fontRegular,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme().disableTheme,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      "no".tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                        fontFamily: AppFontStyle().fontMedium,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => handleSubmitQuiz(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor().warningColor.withOpacity(0.9),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      "yes".tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        color: AppColor().lightCard,
                        fontFamily: AppFontStyle().fontMedium,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
