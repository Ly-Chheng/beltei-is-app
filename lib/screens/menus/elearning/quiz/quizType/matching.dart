import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:beltei_is_app/models/menus/elearning/quizzes/quiz_question_model.dart';
import 'package:get/get.dart';
import 'package:latext/latext.dart';

Widget buildMatching(
  BuildContext context,
  int questionIndex,
  Data question,
  Function handleSelectAnswer,
  Map<int, dynamic> selectedAnswers,
) {
  return MatchingLineWidget(
    leftItems: question.optionsA!.map((e) => e.titleLeft ?? "").toList(),
    rightItems: question.optionsB!.map((e) => e.titleRight ?? "").toList(),
    initialMatches: selectedAnswers[questionIndex] != null ? Map<String, String>.from(selectedAnswers[questionIndex]) : null, // pass existing matches
    onMatchChanged: (mapped) {
      handleSelectAnswer(mapped, questionIndex, "matching");
    },
    optionsA: question.optionsA,
    optionsB: question.optionsB,
  );
}

class MatchingLineWidget extends StatefulWidget {
  final List<OptionsA>? optionsA;
  final List<OptionsB>? optionsB;
  final List<String> leftItems;
  final List<String> rightItems;
  final Map<String, String>? initialMatches; // For persisting matches
  final Function(Map<String, String>) onMatchChanged;

  const MatchingLineWidget({
    super.key,
    required this.leftItems,
    required this.rightItems,
    required this.onMatchChanged,
    this.initialMatches,
    required this.optionsA,
    required this.optionsB,
  });

  @override
  State<MatchingLineWidget> createState() => _MatchingLineWidgetState();
}

class _MatchingLineWidgetState extends State<MatchingLineWidget> {
  Map<String, String> matches = {};
  int? selectedLeft;

  List<GlobalKey> leftKeys = [];
  List<GlobalKey> rightKeys = [];

  @override
  void initState() {
    super.initState();
    leftKeys = List.generate(widget.leftItems.length, (_) => GlobalKey());
    rightKeys = List.generate(widget.rightItems.length, (_) => GlobalKey());

    if (widget.initialMatches != null) {
      matches = Map.from(widget.initialMatches!);
    }
  }

  void selectLeft(int index) {
    setState(() {
      // toggle selection
      if (selectedLeft == index) {
        selectedLeft = null;
      } else {
        selectedLeft = index;
      }
    });
  }

  void selectRight(int index) {
    if (selectedLeft == null) return; // must select a left first

    final leftValue = widget.leftItems[selectedLeft!];
    final rightValue = widget.rightItems[index];

    setState(() {
      matches[leftValue] = rightValue;
      selectedLeft = null; // reset selection after match
    });

    widget.onMatchChanged(matches);
  }

  void undo() {
    if (matches.isNotEmpty) {
      setState(() {
        matches.remove(matches.keys.last);
      });
      widget.onMatchChanged(matches);
    }
  }

  void clearAll() {
    setState(() {
      matches.clear();
    });
    widget.onMatchChanged(matches);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
                onTap: undo,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColor().infoColor10,
                    border: Border.all(color: AppColor().infoColor.withOpacity(.5), width: 1),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.undo_outlined, color: AppTheme().textTheme),
                    ],
                  ),
                )),
            SizedBox(width: 10),
            GestureDetector(
                onTap: clearAll,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColor().dangerColor10,
                    border: Border.all(color: AppColor().dangerColor.withOpacity(.5), width: 1),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.clear_outlined, color: AppTheme().textTheme),
                    ],
                  ),
                )),
          ],
        ),
        SizedBox(height: 16),
        Stack(
          children: [
            // CustomPaint to draw lines
            LayoutBuilder(
              builder: (context, constraints) {
                final parentBox = context.findRenderObject() as RenderBox?;
                if (parentBox == null) return Container();
                return CustomPaint(
                  painter: LinePainter(matches, leftKeys, rightKeys, widget.leftItems, widget.rightItems, parentBox),
                  child: Container(height: widget.leftItems.length * 70.0),
                );
              },
            ),

            // Row with left and right items
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // LEFT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(widget.leftItems.length, (i) {
                      final isMatched = matches.containsKey(widget.leftItems[i]);
                      return GestureDetector(
                        key: leftKeys[i],
                        onTap: () => selectLeft(i),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
                          margin: EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: isMatched ? Colors.amberAccent : (selectedLeft == i ? const Color.fromARGB(255, 255, 230, 138) : AppTheme().cardTheme),
                            boxShadow: [
                              BoxShadow(
                                color: isMatched ? AppColor().secondaryColor : (selectedLeft == i ? Colors.amberAccent : AppTheme().backgroundTheme),
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.optionsA != null && widget.optionsA!.length > i && widget.optionsA![i].imageLeft != null)
                                GestureDetector(
                                  onTap: () => Get.to(() => FullScreenImage(imageUrl: widget.optionsA![i].imageLeft.toString(), typeImage: '')),
                                  child: customImageView(
                                    imageUrl: widget.optionsA![i].imageLeft ?? '',
                                    height: 100,
                                    width: 100,
                                    radius: 8,
                                    borderRadius: 8,
                                  ),
                                ),
                              if (widget.optionsA != null && widget.optionsA!.length > i && widget.optionsA![i].imageLeft != null) SizedBox(height: 10),
                              Builder(
                                builder: (context) => LaTexT(
                                  laTeXCode: Text(widget.leftItems[i],
                                      style: TextStyle(
                                        color: AppTheme().textTheme,
                                        fontSize: AppFontSize(context).normalTextSize + 1,
                                        fontFamily: AppFontStyle().fontRegular,
                                      )),
                                ),
                              ),
                              // Text(
                              //   widget.leftItems[i],
                              //   style: TextStyle(
                              //     fontSize: AppFontSize(context).normalTextSize,
                              //     fontFamily: AppFontStyle().fontRegular,
                              //     color: AppTheme().textTheme,
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                SizedBox(width: 36),
                // RIGHT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(widget.rightItems.length, (i) {
                      final alreadyUsed = matches.containsValue(widget.rightItems[i]);
                      return GestureDetector(
                        key: rightKeys[i],
                        onTap: alreadyUsed ? null : () => selectRight(i),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
                          margin: EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: alreadyUsed ? Colors.amberAccent : AppTheme().cardTheme,
                            boxShadow: [
                              BoxShadow(
                                color: alreadyUsed ? AppColor().secondaryColor : AppTheme().backgroundTheme,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.optionsB != null && widget.optionsB!.length > i && widget.optionsB![i].imageRight != null)
                                GestureDetector(
                                  onTap: () => Get.to(() => FullScreenImage(imageUrl: widget.optionsB![i].imageRight.toString(), typeImage: '')),
                                  child: customImageView(
                                    imageUrl: widget.optionsB![i].imageRight ?? '',
                                    height: 100,
                                    width: 100,
                                    radius: 8,
                                    borderRadius: 8,
                                  ),
                                ),
                              if (widget.optionsB != null && widget.optionsB!.length > i && widget.optionsB![i].imageRight != null) SizedBox(height: 10),
                              Builder(
                                builder: (context) => LaTexT(
                                  laTeXCode: Text(widget.rightItems[i],
                                      style: TextStyle(
                                        color: AppTheme().textTheme,
                                        fontSize: AppFontSize(context).normalTextSize + 1,
                                        fontFamily: AppFontStyle().fontRegular,
                                      )),
                                ),
                              ),
                              // Text(
                              //   widget.rightItems[i],
                              //   style: TextStyle(
                              //     fontSize: AppFontSize(context).normalTextSize,
                              //     fontFamily: AppFontStyle().fontRegular,
                              //     color: AppTheme().textTheme,
                              //   ),
                              //   textAlign: TextAlign.left,
                              // ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

Offset getWidgetCenter(GlobalKey key, RenderBox parentBox, {bool isLeft = true}) {
  final renderBox = key.currentContext!.findRenderObject() as RenderBox;
  final offset = renderBox.localToGlobal(Offset.zero, ancestor: parentBox);
  final dx = isLeft ? offset.dx + renderBox.size.width : offset.dx;
  final dy = offset.dy + renderBox.size.height / 2;
  return Offset(dx, dy);
}

// Custom painter for lines
class LinePainter extends CustomPainter {
  final Map<String, String> matches;
  final List<GlobalKey> leftKeys;
  final List<GlobalKey> rightKeys;
  final List<String> leftItems;
  final List<String> rightItems;
  final RenderBox parentBox;

  LinePainter(this.matches, this.leftKeys, this.rightKeys, this.leftItems, this.rightItems, this.parentBox);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme().textTheme
      ..strokeWidth = 2;

    matches.forEach((left, right) {
      final leftIndex = leftItems.indexOf(left);
      final rightIndex = rightItems.indexOf(right);

      if (leftIndex >= 0 && rightIndex >= 0) {
        final leftPos = getWidgetCenter(leftKeys[leftIndex], parentBox);
        final rightPos = getWidgetCenter(rightKeys[rightIndex], parentBox, isLeft: false);
        canvas.drawLine(leftPos, rightPos, paint);
      }
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
