import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_question_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';

Widget buildTrueFalseButton(
  BuildContext context,
  int index,
  Data question,
  Function handleSelectAnswer,
  Map<int, dynamic> selectedAnswers,
) {
  final cardWidth = MediaQuery.of(context).size.width / 2 - 24;

  return Wrap(
    spacing: 12,
    runSpacing: 12,
    children: [
      ...List.generate(question.options!.length, (optIndex) {
        final optionsAnswer = question.options![optIndex];
        final label = optionsAnswer.titleLeft ?? '';
        final isSelected = selectedAnswers[index] == optionsAnswer.optionId;
        return GestureDetector(
          onTap: () => handleSelectAnswer(optionsAnswer.optionId ?? 0, index, question.typeLabel ?? ''),
          child: Container(
            alignment: Alignment.center,
            width: cardWidth,
            height: 100,
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.amberAccent : AppTheme().cardTheme,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: isSelected ? AppColor().secondaryColor : AppTheme().backgroundTheme, offset: Offset(0, 4), blurRadius: 0),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: AppTheme().textTheme,
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }),
    ],
  );
}
