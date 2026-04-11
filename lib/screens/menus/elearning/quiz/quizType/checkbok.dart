import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_question_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/quiz/controller/quiz_custom_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latext/latext.dart';

Widget buildCheckbox(BuildContext context, int index, Data question, Function handleSelectAnswer, Map<int, dynamic> selectedAnswers) {
  final quizCustomCon = Get.find<QuizCustomController>();
  return Column(
    children: [
      ...List.generate(question.options!.length, (optIndex) {
        final optionsAnswer = question.options![optIndex];
        final letter = question.mainprogramId == 1 ? quizCustomCon.khmerLetters[optIndex] : (optIndex + 1).toString();
        final isSelected = selectedAnswers[index]?.contains(optionsAnswer.optionId) ?? false;
        final image = question.options![optIndex].imageLeft ?? question.options![optIndex].imageLeft ?? '';
        return GestureDetector(
          onTap: () => handleSelectAnswer(optionsAnswer.optionId ?? 0, index, question.typeLabel ?? ''),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 16),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.amberAccent : AppTheme().cardTheme,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: isSelected ? AppColor().secondaryColor : AppTheme().backgroundTheme, offset: Offset(0, 4), blurRadius: 0),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (image.isNotEmpty)
                        GestureDetector(
                          onTap: () => Get.to(() => FullScreenImage(imageUrl: question.options![optIndex].imageLeft.toString(), typeImage: '')),
                          child: customImageView(
                            imageUrl: question.options![optIndex].imageLeft ?? '',
                            height: 100,
                            width: 100,
                            radius: 8,
                            borderRadius: 8,
                          ),
                        ),
                      if (image.isNotEmpty) SizedBox(height: 10),
                      Builder(
                        builder: (context) => LaTexT(
                          laTeXCode: Text('$letter. ${question.options![optIndex].titleLeft ?? ''}',
                              style: TextStyle(
                                color: AppTheme().textTheme,
                                fontSize: AppFontSize(context).normalTextSize + 1,
                                fontFamily: AppFontStyle().fontRegular,
                              )),
                        ),
                      ),
                      // Text(
                      //   '$letter.  ${question.options![optIndex].titleLeft ?? ''}',
                      //   style: TextStyle(
                      //     color: AppTheme().textTheme,
                      //     fontSize: AppFontSize(context).normalTextSize,
                      //     fontFamily: AppFontStyle().fontMedium,
                      //   ),
                      // ),
                    ],
                  ),
                ),
                Icon(
                  isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                  color: isSelected ? AppTheme().cardTheme : AppTheme().disableDarkerTheme,
                  size: 28,
                )
              ],
            ),
          ),
        );
      })
    ],
  );
}
