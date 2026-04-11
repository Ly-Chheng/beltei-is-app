import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_question_model.dart';
import 'package:get/get.dart';
import 'package:latext/latext.dart';

Widget buildOrdering(BuildContext context, int index, Data question, Function handleSelectAnswer, Map<int, dynamic> selectedAnswers) {
  return Theme(
    data: Theme.of(context).copyWith(
      canvasColor: Colors.transparent,
      shadowColor: Colors.transparent,
    ),
    child: ReorderableListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      clipBehavior: Clip.none,
      children: [
        for (int i = 0; i < question.options!.length; i++)
          Material(
            color: Colors.transparent,
            key: ValueKey(question.options![i]),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 16),
              margin: EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: AppTheme().backgroundTheme, offset: Offset(0, 4), blurRadius: 0),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if (question.options![i].imageLeft != null)
                          GestureDetector(
                            onTap: () => Get.to(() => FullScreenImage(imageUrl: question.options![i].imageLeft.toString(), typeImage: '')),
                            child: customImageView(
                              imageUrl: question.options![i].imageLeft ?? '',
                              height: 100,
                              width: 100,
                              radius: 8,
                              borderRadius: 8,
                            ),
                          ),
                        if (question.options![i].titleLeft != null && question.options![i].imageLeft != null) SizedBox(height: 10),
                        if (question.options![i].titleLeft != null)
                          Builder(
                            builder: (context) => LaTexT(
                              laTeXCode: Text(question.options![i].titleLeft ?? '',
                                  style: TextStyle(
                                    color: AppTheme().textTheme,
                                    fontSize: AppFontSize(context).normalTextSize + 1,
                                    fontFamily: AppFontStyle().fontRegular,
                                  )),
                            ),
                          ),
                        // Text(
                        //   question.options![i].titleLeft ?? '',
                        //   style: TextStyle(
                        //     color: AppTheme().textTheme,
                        //     fontSize: AppFontSize(context).normalTextSize,
                        //     fontFamily: AppFontStyle().fontMedium,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  ReorderableDragStartListener(
                    index: i,
                    child: Icon(
                      Icons.drag_handle,
                      color: AppTheme().textTheme,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
      onReorder: (oldIndex, newIndex) {
        if (newIndex > oldIndex) newIndex -= 1;

        // Reorder options
        final items = List<Options>.from(question.options!);
        final movedItem = items.removeAt(oldIndex);
        items.insert(newIndex, movedItem);
        question.options = items;

        // Update answer state automatically
        handleSelectAnswer(items, index, 'ordering');
      },
    ),
  );
}
