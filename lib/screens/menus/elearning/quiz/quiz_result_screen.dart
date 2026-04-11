import 'package:beltei_is_app/screens/menus/elearning/quiz/quiz_review_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class QuizResultScreen extends StatelessWidget {
  final int quizLessonId;
  final int score;
  final int totalQuestions;

  const QuizResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.quizLessonId,
  });

  @override
  Widget build(BuildContext context) {
    final double percentage = (score / totalQuestions) * 100;

    return PopScope(
      canPop: false, // block back press unless we allow manually
      onPopInvoked: (didPop) async {
        if (didPop) return;
      },
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 173, 221, 255),
        body: SizedBox(
          height: double.infinity,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        percentage >= 50 ? 'assets/images/others/welldone.json' : 'assets/images/others/fail.json',
                        height: 180,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        percentage >= 50 ? 'welldone'.tr : "keep_trying".tr,
                        style: TextStyle(
                          fontSize: 26,
                          fontFamily: AppFontStyle().fontBold,
                          color: AppTheme().textTheme,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        percentage >= 50 ? "welldone_desc".tr : "keep_trying_desc".tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).normalTextSize,
                          fontFamily: AppFontStyle().fontRegular,
                          color: AppTheme().textTheme,
                        ),
                      ),

                      const SizedBox(height: 32),

                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 140,
                            width: 140,
                            child: CircularProgressIndicator(
                              value: score / totalQuestions,
                              strokeWidth: 12,
                              backgroundColor: Colors.grey.shade300,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                percentage >= 50 ? const Color(0xFF4CAF50) : const Color(0xFFE57373),
                              ),
                            ),
                          ),
                          Text(
                            "${percentage.toStringAsFixed(0)}%",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),
                      Container(
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(color: AppTheme().cardTheme, borderRadius: BorderRadius.circular(16)),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildStatItem("correct".tr, score, Colors.green, context),
                                _buildStatItem("wrong".tr, totalQuestions - score, Colors.red, context),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      // ✅ Buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: AppTheme().textTheme.withOpacity(.5)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 28,
                                    vertical: 14,
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(context)
                                    ..pop()
                                    ..pop();
                                },
                                child: Text(
                                  "continue".tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    color: AppTheme().textTheme,
                                    fontFamily: AppFontStyle().fontMedium,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor().successColor,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  side: BorderSide(color: AppColor().successColor),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                                ),
                                onPressed: () => Get.to(() => QuizReviewScreen(
                                      quizLessonId: quizLessonId,
                                    )),
                                child: Text(
                                  "check_result".tr,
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
                      ),
                    ],
                  ),
                  if (percentage >= 50) Positioned(top: 10, child: Lottie.asset('assets/images/others/confetti.json', height: 590)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, int value, Color color, BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            color: AppColor().secondaryText,
            fontFamily: AppFontStyle().fontRegular,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "$value",
          style: TextStyle(
            fontSize: 24,
            color: color,
            fontFamily: AppFontStyle().fontBold,
          ),
        ),
      ],
    );
  }
}
