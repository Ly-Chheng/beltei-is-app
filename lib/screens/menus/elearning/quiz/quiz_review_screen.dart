import 'package:audioplayers/audioplayers.dart';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/elearning/quizzes/quiz_controller.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_review_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/controller/quiz_custom_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/audio_widget.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latext/latext.dart';

class QuizReviewScreen extends StatefulWidget {
  final int quizLessonId;
  const QuizReviewScreen({super.key, required this.quizLessonId});

  @override
  State<QuizReviewScreen> createState() => _QuizReviewScreenState();
}

class _QuizReviewScreenState extends State<QuizReviewScreen> {
  final quizReviewCon = Get.put(QuizController());
  final customQuizCon = Get.put(QuizCustomController());
  final audioController = Get.put(AudioPlayerController());

  final accessToken = GlobalConfig.accessToken;
  late AudioPlayer player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      quizReviewCon.fetchQuizReview(widget.quizLessonId);
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        /// APP BAR SECTION
        appBar: customAppBar(title: 'check_result'.tr, context: context),

        /// BODY SECTION
        body: Obx(() {
          final data = quizReviewCon.quizReviewList.value.data;
          if (data == null) return const Center(child: CircularProgressIndicator());

          return ListView(
            children: [
              ...data.asMap().entries.map((entry) {
                final review = entry.value;
                final index = entry.key;
                final studentList = review.studentAnswer;
                // final List<String> allAudios = data.where((q) => q.audio != null && q.audio!.isNotEmpty).map((q) => q.audio!).toList();
                // final audioIndex = allAudios.indexOf(review.audio!);

                return Container(
                  margin: EdgeInsets.only(bottom: 16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme().cardTheme,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme().textTheme.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // QUESTION
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          /// question title
                          _buildTextLabel(label: "${"question_num".tr} ${index + 1}"),

                          /// question score
                          _buildTextLabel(
                            label: "${review.studentScore} ${"score".tr}",
                            color: handleCheckAnswer(review.studentAnswer, review.correctAnswer, review.questionType ?? 1) ? AppColor().successColor : AppColor().dangerColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // QUESTION LABEL
                      _buildTextLabel(label: review.label ?? '', fontFamily: AppFontStyle().fontRegular),
                      const SizedBox(height: 12),

                      // QUESTION
                      Container(
                        padding: EdgeInsets.all(16),
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColor().infoColor10,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColor().infoColor.withOpacity(.5), width: 1),
                        ),
                        child: Column(
                          children: [
                            review.questionType == 6
                                ? Wrap(
                                    children: [
                                      for (int i = 0; i < review.correctAnswer.length; i++) ...[
                                        // Part before the blank
                                        // Text(
                                        //   " ${review.options!.first.titleLeft!.split('___')[i]} ",
                                        //   style: TextStyle(
                                        //     color: AppTheme().textTheme,
                                        //     fontSize: AppFontSize(context).descriptionLargeSize,
                                        //     fontFamily: AppFontStyle().fontRegular,
                                        //   ),
                                        // ),
                                        Builder(
                                          builder: (context) => LaTexT(
                                            laTeXCode: Text(" ${review.options!.first.titleLeft!.split('___')[i]} ",
                                                style: TextStyle(
                                                  color: AppTheme().textTheme,
                                                  fontSize: AppFontSize(context).normalTextSize + 1,
                                                  fontFamily: AppFontStyle().fontRegular,
                                                )),
                                          ),
                                        ),
                                        // The blank / student's answer
                                        Builder(
                                          builder: (context) => LaTexT(
                                            laTeXCode: Text(studentList.length > i ? (studentList[i] ?? '______') : '______',
                                                style: TextStyle(
                                                  color: studentList.length > i ? (studentList[i] == review.correctAnswer[i] ? Colors.green : Colors.red) : Colors.black,
                                                  fontSize: AppFontSize(context).normalTextSize + 1,
                                                  fontFamily: AppFontStyle().fontRegular,
                                                )),
                                          ),
                                        ),
                                        // Text(
                                        //   studentList.length > i ? (studentList[i] ?? '______') : '______',
                                        //   style: TextStyle(
                                        //     color: studentList.length > i ? (studentList[i] == review.correctAnswer[i] ? Colors.green : Colors.red) : Colors.black,
                                        //     fontSize: AppFontSize(context).descriptionLargeSize,
                                        //     fontFamily: AppFontStyle().fontMedium,
                                        //   ),
                                        // ),
                                      ],
                                      // Last part after the final blank
                                      Builder(
                                        builder: (context) => LaTexT(
                                          laTeXCode: Text(review.options!.first.titleLeft!.split('___').last,
                                              style: TextStyle(
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).normalTextSize + 1,
                                                fontFamily: AppFontStyle().fontRegular,
                                              )),
                                        ),
                                      ),
                                      // Text(
                                      //   review.options!.first.titleLeft!.split('___').last,
                                      //   style: TextStyle(
                                      //     color: AppTheme().textTheme,
                                      //     fontSize: AppFontSize(context).descriptionLargeSize,
                                      //     fontFamily: AppFontStyle().fontRegular,
                                      //   ),
                                      // ),
                                    ],
                                  )

                                // RichText(
                                //     text: TextSpan(
                                //       children: [
                                //         for (int i = 0; i < review.correctAnswer.length; i++) ...[
                                //           // Part before the blank
                                //           TextSpan(
                                //             text: " ${review.options!.first.titleLeft!.split('___')[i]} ",
                                //             style: TextStyle(
                                //               color: AppTheme().textTheme,
                                //               fontSize: AppFontSize(context).descriptionLargeSize,
                                //               fontFamily: AppFontStyle().fontRegular,
                                //             ),
                                //           ),
                                //           // The blank / student's answer
                                //           TextSpan(
                                //             text: studentList.length > i ? (studentList[i] ?? '______') : '______',
                                //             style: TextStyle(
                                //               color: studentList.length > i ? (studentList[i] == review.correctAnswer[i] ? Colors.green : Colors.red) : Colors.black,
                                //               fontSize: AppFontSize(context).descriptionLargeSize,
                                //               fontFamily: AppFontStyle().fontMedium,
                                //             ),
                                //           ),
                                //         ],
                                //         // Last part after the final blank
                                //         TextSpan(
                                //           text: review.options!.first.titleLeft!.split('___').last,
                                //           style: TextStyle(
                                //             color: AppTheme().textTheme,
                                //             fontSize: AppFontSize(context).descriptionLargeSize,
                                //             fontFamily: AppFontStyle().fontRegular,
                                //           ),
                                //         ),
                                //       ],
                                //     ),
                                //   )
                                : Builder(
                                    builder: (context) => LaTexT(
                                      laTeXCode: Text(review.questionTitle ?? '',
                                          style: TextStyle(
                                            color: AppTheme().textTheme,
                                            fontSize: AppFontSize(context).normalTextSize + 1,
                                            fontFamily: AppFontStyle().fontRegular,
                                          )),
                                    ),
                                  ),
                            // Text(review.questionTitle ?? '',
                            //     style: TextStyle(
                            //       color: AppTheme().textTheme,
                            //       fontSize: AppFontSize(context).normalTextSize + 1,
                            //       fontFamily: AppFontStyle().fontRegular,
                            //     )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (review.audio != null && review.audio!.isNotEmpty)
                        PlayerWidget(
                          player: AudioPlayer(),
                          audioUrls: [review.audio ?? ''],
                        ),
                      // QUESTION IMAGE
                      if (review.image != null && review.image!.isNotEmpty)
                        Center(
                          child: GestureDetector(
                            onTap: () => Get.to(() => FullScreenImage(imageUrl: review.image ?? '', typeImage: '')),
                            child: customImageView(imageUrl: review.image ?? '', height: 200, width: 200, radius: 8, borderRadius: 8),
                          ),
                        ),
                      if (review.image != null && review.image!.isNotEmpty) const SizedBox(height: 12),

                      // ANSWER MULTIPLE CHOICE || TRUE/FALSE
                      if ([1, 2].contains(review.questionType ?? 1))
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // label
                            _buildTextLabel(label: "${'answer'.tr} ៖ ", fontFamily: AppFontStyle().fontRegular),
                            const SizedBox(height: 12),
                            // STUDENT ANSWER
                            ...review.options!.asMap().entries.map((option) {
                              final optIndex = option.key;
                              final optionsAnswer = option.value;
                              final letter = review.mainprogramId == 1 ? customQuizCon.khmerLetters[optIndex] : customQuizCon.englishLetters[optIndex];
                              final image = optionsAnswer.imageLeft ?? '';
                              // check answer highlight
                              final isSelected = review.studentAnswer == optionsAnswer.optionId;
                              final isCorrect = review.correctAnswer == optionsAnswer.optionId;
                              final colorCheck = isCorrect
                                  ? AppColor().successColor
                                  : isSelected
                                      ? AppColor().dangerColor
                                      : AppTheme().skeletonbaseColorTheme;
                              return Container(
                                margin: EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                                decoration: BoxDecoration(
                                  color: colorCheck.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: colorCheck.withOpacity(.5), width: 1),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (image.isNotEmpty)
                                      GestureDetector(
                                        onTap: () => Get.to(() => FullScreenImage(imageUrl: image, typeImage: '')),
                                        child: customImageView(imageUrl: image, height: 100, width: 100, radius: 8, borderRadius: 8),
                                      ),
                                    if (image.isNotEmpty) SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Builder(
                                            builder: (context) => LaTexT(
                                              laTeXCode: Text('$letter.  ${optionsAnswer.titleOption ?? ''}',
                                                  style: TextStyle(
                                                    color: AppTheme().textTheme,
                                                    fontSize: AppFontSize(context).normalTextSize + 1,
                                                    fontFamily: AppFontStyle().fontRegular,
                                                  )),
                                            ),
                                          ),
                                        ),
                                        //   Text(
                                        //     '$letter.  ${optionsAnswer.titleOption ?? ''}',
                                        //     style: TextStyle(
                                        //       color: AppTheme().textTheme,
                                        //       fontSize: AppFontSize(context).normalTextSize,
                                        //       fontFamily: AppFontStyle().fontMedium,
                                        //     ),
                                        //     maxLines: 3,
                                        //     overflow: TextOverflow.ellipsis,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            })
                          ],
                        ),

                      // ORDERING ANSWER
                      if (review.questionType == 3)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // label
                            _buildTextLabel(label: "${'correct_answer'.tr} ៖ ", fontFamily: AppFontStyle().fontRegular),
                            const SizedBox(height: 12),
                            // Correct Answer
                            ...review.options!.asMap().entries.map((option) {
                              final optionsAnswer = option.value;
                              final image = optionsAnswer.imageLeft ?? '';
                              return Container(
                                margin: EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppTheme().skeletonbaseColorTheme,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppTheme().borderTheme, width: 1),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (image.isNotEmpty)
                                      GestureDetector(
                                        onTap: () => Get.to(() => FullScreenImage(imageUrl: image, typeImage: '')),
                                        child: customImageView(imageUrl: image, height: 100, width: 100, radius: 8, borderRadius: 8),
                                      ),
                                    if (image.isNotEmpty && optionsAnswer.titleOption != null) SizedBox(height: 10),
                                    if (optionsAnswer.titleOption != null)
                                      Builder(
                                        builder: (context) => LaTexT(
                                          laTeXCode: Text(optionsAnswer.titleOption ?? '',
                                              style: TextStyle(
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).normalTextSize + 1,
                                                fontFamily: AppFontStyle().fontRegular,
                                              )),
                                        ),
                                      ),
                                    // Text(
                                    //   optionsAnswer.titleOption ?? '',
                                    //   style: TextStyle(
                                    //     color: AppTheme().textTheme,
                                    //     fontSize: AppFontSize(context).normalTextSize,
                                    //     fontFamily: AppFontStyle().fontMedium,
                                    //   ),
                                    // ),
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 12),

                            // label
                            _buildTextLabel(label: "${'your_answer'.tr} ៖ ", fontFamily: AppFontStyle().fontRegular),
                            const SizedBox(height: 12),
                            // STUDENT ANSWER
                            ...studentList.asMap().entries.map((option) {
                              final index = option.key;
                              final answerId = option.value;

                              final studentAnswer = review.options?.firstWhereOrNull((element) => element.optionId == answerId);
                              final image = studentAnswer?.imageLeft ?? '';
                              final isCorrect = studentAnswer?.order == index + 1;
                              final colorCheck = isCorrect ? AppColor().successColor : AppColor().dangerColor;

                              return Container(
                                margin: EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: colorCheck.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: colorCheck.withOpacity(.5), width: 1),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (image.isNotEmpty)
                                      GestureDetector(
                                        onTap: () => Get.to(() => FullScreenImage(imageUrl: image, typeImage: '')),
                                        child: customImageView(imageUrl: image, height: 100, width: 100, radius: 8, borderRadius: 8),
                                      ),
                                    if (image.isNotEmpty && studentAnswer?.titleOption != null) SizedBox(height: 10),
                                    if (studentAnswer?.titleOption != null)
                                      Builder(
                                        builder: (context) => LaTexT(
                                          laTeXCode: Text(studentAnswer?.titleOption ?? '',
                                              style: TextStyle(
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).normalTextSize + 1,
                                                fontFamily: AppFontStyle().fontRegular,
                                              )),
                                        ),
                                      ),
                                    // Text(
                                    //   studentAnswer?.titleOption ?? '',
                                    //   style: TextStyle(
                                    //     color: AppTheme().textTheme,
                                    //     fontSize: AppFontSize(context).normalTextSize,
                                    //     fontFamily: AppFontStyle().fontMedium,
                                    //   ),
                                    //   maxLines: 3,
                                    //   overflow: TextOverflow.ellipsis,
                                    // ),
                                  ],
                                ),
                              );
                            })
                          ],
                        ),
                      const SizedBox(height: 12),

                      // MATCHING ANSWER
                      if (review.questionType == 4)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // label
                            _buildTextLabel(label: "${'correct_answer'.tr} ៖ ", fontFamily: AppFontStyle().fontRegular),
                            const SizedBox(height: 12),
                            // Correct Answer
                            ...review.options!.asMap().entries.map((option) {
                              final optionsAnswer = option.value;
                              final imageLeft = optionsAnswer.imageLeft ?? '';
                              return Container(
                                width: double.infinity,
                                margin: EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                                decoration: BoxDecoration(
                                  color: AppTheme().skeletonbaseColorTheme,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppTheme().borderTheme, width: 1),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (imageLeft.isNotEmpty)
                                            GestureDetector(
                                              onTap: () => Get.to(() => FullScreenImage(imageUrl: imageLeft, typeImage: '')),
                                              child: customImageView(imageUrl: imageLeft, height: 100, width: 100, radius: 8, borderRadius: 8),
                                            ),
                                          if (imageLeft.isNotEmpty) SizedBox(height: 10),
                                          Builder(
                                            builder: (context) => LaTexT(
                                              laTeXCode: Text(optionsAnswer.titleLeft ?? '',
                                                  style: TextStyle(
                                                    color: AppTheme().textTheme,
                                                    fontSize: AppFontSize(context).normalTextSize + 1,
                                                    fontFamily: AppFontStyle().fontRegular,
                                                  )),
                                            ),
                                          ),
                                          // Text(
                                          //   '${optionsAnswer.titleLeft}',
                                          //   style: TextStyle(
                                          //     color: AppTheme().textTheme,
                                          //     fontSize: AppFontSize(context).normalTextSize,
                                          //     fontFamily: AppFontStyle().fontRegular,
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        '→',
                                        style: TextStyle(
                                          color: AppTheme().textTheme,
                                          fontSize: AppFontSize(context).normalTextSize,
                                          fontFamily: AppFontStyle().fontRegular,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Builder(
                                        builder: (context) => LaTexT(
                                          laTeXCode: Text(optionsAnswer.titleRight!.join(', '),
                                              style: TextStyle(
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).normalTextSize + 1,
                                                fontFamily: AppFontStyle().fontRegular,
                                              )),
                                        ),
                                      ),
                                      // Text(
                                      //   optionsAnswer.titleRight!.join(', '),
                                      //   style: TextStyle(
                                      //     color: AppTheme().textTheme,
                                      //     fontSize: AppFontSize(context).normalTextSize,
                                      //     fontFamily: AppFontStyle().fontRegular,
                                      //   ),
                                      // ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 12),

                            // label
                            _buildTextLabel(label: "${'your_answer'.tr} ៖ ", fontFamily: AppFontStyle().fontRegular),
                            const SizedBox(height: 12),
                            // STUDENT ANSWER
                            ...studentList.map((stuOtp) {
                              final isCorrect = review.options?.any((option) => option.titleLeft == stuOtp.titleLeft && option.titleRight == stuOtp.titleRight);
                              final imageLeft = stuOtp.imageLeft ?? '';
                              final colorCheck = isCorrect == true ? AppColor().successColor : AppColor().dangerColor;
                              return Container(
                                margin: EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                                decoration: BoxDecoration(
                                  color: colorCheck.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: colorCheck, width: 1),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (imageLeft.isNotEmpty)
                                            GestureDetector(
                                              onTap: () => Get.to(() => FullScreenImage(imageUrl: imageLeft, typeImage: '')),
                                              child: customImageView(imageUrl: imageLeft, height: 100, width: 100, radius: 8, borderRadius: 8),
                                            ),
                                          if (imageLeft.isNotEmpty) SizedBox(height: 10),
                                          Builder(
                                            builder: (context) => LaTexT(
                                              laTeXCode: Text(stuOtp.titleLeft,
                                                  style: TextStyle(
                                                    color: AppTheme().textTheme,
                                                    fontSize: AppFontSize(context).normalTextSize + 1,
                                                    fontFamily: AppFontStyle().fontRegular,
                                                  )),
                                            ),
                                          ),
                                          // Text(
                                          //   '${stuOtp.titleLeft}',
                                          //   style: TextStyle(
                                          //     color: AppTheme().textTheme,
                                          //     fontSize: AppFontSize(context).normalTextSize,
                                          //     fontFamily: AppFontStyle().fontRegular,
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        '→',
                                        style: TextStyle(
                                          color: AppTheme().textTheme,
                                          fontSize: AppFontSize(context).normalTextSize,
                                          fontFamily: AppFontStyle().fontRegular,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Builder(
                                        builder: (context) => LaTexT(
                                          laTeXCode: Text(stuOtp.titleRight,
                                              style: TextStyle(
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).normalTextSize + 1,
                                                fontFamily: AppFontStyle().fontRegular,
                                              )),
                                        ),
                                      ),
                                      // Text(
                                      //   '${stuOtp.titleRight}',
                                      //   style: TextStyle(
                                      //     color: AppTheme().textTheme,
                                      //     fontSize: AppFontSize(context).normalTextSize,
                                      //     fontFamily: AppFontStyle().fontRegular,
                                      //   ),
                                      // ),
                                    ),
                                  ],
                                ),
                              );
                            })
                          ],
                        ),
                      const SizedBox(height: 12),

                      // ANSWER OF CHECKBOX
                      if (review.questionType == 5)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // label
                            _buildTextLabel(label: "${'select_answer'.tr} ៖ ", fontFamily: AppFontStyle().fontRegular),
                            const SizedBox(height: 12),
                            // STUDENT ANSWER
                            ...review.options!.asMap().entries.map((option) {
                              final optIndex = option.key;
                              final optionsAnswer = option.value;
                              final letter = review.mainprogramId == 1 ? customQuizCon.khmerLetters[optIndex] : customQuizCon.englishLetters[optIndex];

                              // check answer highlight
                              final isSelected = review.studentAnswer.contains(optionsAnswer.optionId);
                              final isCorrect = review.correctAnswer.contains(optionsAnswer.optionId);
                              final iconSelect = isSelected ? Icons.check_box : Icons.check_box_outline_blank;
                              // final color = isCorrect ? AppColor().successColor : AppColor().dangerColor;
                              final iconColor = isCorrect
                                  ? AppColor().successColor
                                  : isSelected
                                      ? AppColor().dangerColor
                                      : AppTheme().skeletonbaseColorTheme;
                              return Container(
                                margin: EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
                                decoration: BoxDecoration(
                                  color: iconColor.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: iconColor.withOpacity(.8), width: 1),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (optionsAnswer.imageLeft != null && optionsAnswer.imageLeft!.isNotEmpty)
                                            GestureDetector(
                                              onTap: () => Get.to(() => FullScreenImage(imageUrl: optionsAnswer.imageLeft!, typeImage: '')),
                                              child: customImageView(imageUrl: optionsAnswer.imageLeft!, height: 100, width: 100, radius: 8, borderRadius: 8),
                                            ),
                                          if (optionsAnswer.imageLeft != null && optionsAnswer.imageLeft!.isNotEmpty) SizedBox(height: 10),
                                          Builder(
                                            builder: (context) => LaTexT(
                                              laTeXCode: Text('$letter.  ${optionsAnswer.titleOption ?? ''}',
                                                  style: TextStyle(
                                                    color: AppTheme().textTheme,
                                                    fontSize: AppFontSize(context).normalTextSize + 1,
                                                    fontFamily: AppFontStyle().fontRegular,
                                                  )),
                                            ),
                                          ),
                                          // Text(
                                          //   '$letter.  ${optionsAnswer.titleOption ?? ''}',
                                          //   style: TextStyle(
                                          //     color: AppTheme().textTheme,
                                          //     fontSize: AppFontSize(context).normalTextSize,
                                          //     fontFamily: AppFontStyle().fontRegular,
                                          //   ),
                                          //   maxLines: 3,
                                          //   overflow: TextOverflow.ellipsis,
                                          // ),
                                        ],
                                      ),
                                      // child: Text(
                                      //   '$letter.  ${optionsAnswer.titleOption}',
                                      //   style: TextStyle(
                                      //     color: AppTheme().textTheme,
                                      //     fontSize: AppFontSize(context).normalTextSize,
                                      //     fontFamily: AppFontStyle().fontMedium,
                                      //   ),
                                      //   maxLines: 3,
                                      //   overflow: TextOverflow.ellipsis,
                                      // ),
                                    ),
                                    Icon(iconSelect, color: iconColor),
                                  ],
                                ),
                              );
                            })
                          ],
                        ),
                      const SizedBox(height: 12),

                      // FILL IN THE GAP
                      if (review.questionType == 6)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Label
                            Text(
                              "${"your_gap_filling".tr} ៖ ",
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize + 1,
                                fontFamily: AppFontStyle().fontRegular,
                                color: AppTheme().textTheme,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Answers
                            ...review.options!.first.titleRight!.asMap().entries.map((entry) {
                              final index = entry.key;

                              final studentAns = studentList.length > index ? studentList[index] : null;
                              final correctAns = review.correctAnswer.length > index ? review.correctAnswer[index] : null;
                              final isCorrect = studentAns == correctAns;

                              final color = isCorrect ? AppColor().successColor : AppColor().dangerColor;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: color.withOpacity(0.1),
                                  border: Border.all(color: color, width: 1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Builder(
                                  builder: (context) => LaTexT(
                                    laTeXCode: Text('${studentAns ?? '_____'} ${isCorrect ? "✅" : " ❌ (${"gap_filling_answer".tr}: $correctAns)"}',
                                        style: TextStyle(
                                          color: AppTheme().textTheme,
                                          fontSize: AppFontSize(context).normalTextSize + 1,
                                          fontFamily: AppFontStyle().fontRegular,
                                        )),
                                  ),
                                ),
                                // Text(
                                //   '${studentAns ?? '_____'} ${isCorrect ? "✅" : " ❌ (${"gap_filling_answer".tr}: $correctAns)"}',
                                //   style: TextStyle(
                                //     fontSize: AppFontSize(context).normalTextSize,
                                //     fontFamily: AppFontStyle().fontRegular,
                                //     color: AppTheme().textTheme,
                                //   ),
                                // ),
                              );
                            }),
                          ],
                        ),
                    ],
                  ),
                );
              }),
            ],
          );
        }));
  }

  Widget fillGapWithLatex({
    required BuildContext context,
    required String questionText, // contains ___
    required List<String> studentList,
    required List<String> correctAnswers,
  }) {
    final parts = questionText.split('___');

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: List.generate(parts.length, (index) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔹 Text / LaTeX part
            LaTexT(
              laTeXCode: Text(
                parts[index],
                style: TextStyle(
                  color: AppTheme().textTheme,
                  fontSize: AppFontSize(context).descriptionLargeSize,
                  fontFamily: AppFontStyle().fontRegular,
                ),
              ),
            ),

            // 🔹 Blank / Answer
            if (index < correctAnswers.length)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  studentList.length > index ? studentList[index] : '______',
                  style: TextStyle(
                    color: studentList.length > index ? (studentList[index] == correctAnswers[index] ? Colors.green : Colors.red) : Colors.black,
                    fontSize: AppFontSize(context).descriptionLargeSize,
                    fontFamily: AppFontStyle().fontMedium,
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildTextLabel({required String label, Color? color, double? fontSize, String? fontFamily}) {
    return Text(label,
        style: TextStyle(
          fontSize: fontSize ?? AppFontSize(context).normalTextSize,
          fontFamily: fontFamily ?? AppFontStyle().fontMedium,
          color: color ?? AppTheme().textTheme,
        ));
  }

  bool handleCheckAnswer(dynamic studentAnswer, dynamic correctAnswer, int type) {
    // Type 1 & 2 → Single choice (value vs value)
    if (type == 1 || type == 2) {
      return studentAnswer == correctAnswer;
    }

    // Type 3 → Ordering (must match exactly)
    else if (type == 3) {
      return listEquals(studentAnswer, correctAnswer);
    }

    // Type 5 → Checkbox (sort before compare)
    else if (type == 5) {
      List sortedStudent = [...studentAnswer]..sort();
      List sortedCorrect = [...correctAnswer]..sort();
      return listEquals(sortedStudent, sortedCorrect);
    }

    // Type 4 → Matching (compare left/right pairs)
    else if (type == 4) {
      if (studentAnswer == null || correctAnswer == null) return false;

      List<StudentAnswerMatch> studentList = studentAnswer as List<StudentAnswerMatch>;
      List<CorrectAnswerMatch> correctList = correctAnswer as List<CorrectAnswerMatch>;

      // Convert to Map<String, String> for comparison
      Map<String, String> studentMap = {};
      for (var s in studentList) {
        studentMap[s.titleLeft.toString()] = s.titleRight ?? '';
      }

      Map<String, String> correctMap = {};
      for (var c in correctList) {
        correctMap[c.titleLeft.toString()] = c.titleRight ?? '';
      }

      // Compare keys and values
      if (studentMap.length != correctMap.length) return false;

      for (var key in correctMap.keys) {
        if (!studentMap.containsKey(key)) return false;
        if (studentMap[key] != correctMap[key]) return false;
      }

      return true;
    }

    return false; // fallback
  }
}
