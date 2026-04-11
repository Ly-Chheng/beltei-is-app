import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class QuizInstruction extends StatefulWidget {
  const QuizInstruction({super.key});

  @override
  State<QuizInstruction> createState() => _QuizInstructionState();
}

class _QuizInstructionState extends State<QuizInstruction> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

// Quiz instruction data
  final List quizInstructions = [
    {
      "id": 1,
      "title": 'introduction_instructions'.tr,
      "subtitle": 'description_introduction_instructions'.tr,
      "imagePath": 'assets/images/quiz/introduction.png',
    },
    {
      "id": 2,
      "title": 'multiple'.tr,
      "subtitle": 'description_multipleChoices'.tr,
      "imagePath": 'assets/images/quiz/multiple_choice.png',
    },
    {
      "id": 3,
      "title": 'true_false'.tr,
      "subtitle": 'description_true_false'.tr,
      "imagePath": 'assets/images/quiz/true_false.png',
    },
    {
      "id": 4,
      "title": 'checkbox'.tr,
      "subtitle": 'description_checkbox'.tr,
      "imagePath": 'assets/images/quiz/checkbox.png',
    },
    {
      "id": 5,
      "title": 'ordering'.tr,
      "subtitle": 'description_ordering'.tr,
      "imagePath": 'assets/images/quiz/ordering.png',
    },
    {
      "id": 6,
      "title": 'matching'.tr,
      "subtitle": 'description_matching'.tr,
      "imagePath": 'assets/images/quiz/matching.png',
    },
    {
      "id": 7,
      "title": 'fill_in_gap'.tr,
      "subtitle": 'description_gapfilling'.tr,
      "imagePath": 'assets/images/quiz/gap_filling.png',
    },
  ];

  void _next() {
    // if (_currentIndex == quizInstructions.length - 1) {
    final storage = GetStorage();
    storage.write('quiz_instruction', true);
    Get.back();
    // }
  }

  // void _previous() {
  //   if (_currentIndex > 0) {
  //     _pageController.previousPage(
  //       duration: Duration(milliseconds: 300),
  //       curve: Curves.easeInOut,
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: AppTheme().cardTheme,
      child: SizedBox(
        height: 420,
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: quizInstructions.length,
                    onPageChanged: (index) {
                      setState(() => _currentIndex = index);
                    },
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              quizInstructions[index]["imagePath"]!,
                              height: 160,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              "${quizInstructions[index]["title"]!}",
                              style: TextStyle(
                                fontSize: AppFontSize(context).descriptionLargeSize,
                                fontFamily: AppFontStyle().fontMedium,
                                color: AppTheme().textTheme,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "${quizInstructions[index]["subtitle"]!}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontRegular,
                                color: AppColor().secondaryText,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.close, color: AppColor().secondaryText),
                    ),
                  ),
                ],
              ),
            ),

            /// Dots Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                quizInstructions.length,
                (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentIndex == index ? 20 : 8,
                  decoration: BoxDecoration(
                    color: _currentIndex == index ? AppColor().infoColor : AppTheme().disableTheme,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Button
            // if (_currentIndex == quizInstructions.length - 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor().infoColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  shadowColor: Colors.transparent,
                ),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  width: double.infinity,
                  child: Text(
                    "i_understand".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppColor().lightCard,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            /// Buttons
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16),
            //   child: Row(
            //     children: [
            //       if (_currentIndex > 0)
            //         // TextButton(
            //         //   onPressed: _previous,
            //         //   child: Text("Previous"),
            //         // ),
            //         _buildIconButton(context, _previous, 'previous'),
            //       Spacer(),
            //       // ElevatedButton(
            //       //   onPressed: _next,
            //       //   child: Text(
            //       //     _currentIndex == quizInstructions.length - 1 ? "Finish" : "Next",
            //       //   ),
            //       // ),
            //       _buildIconButton(context, _next, 'next'),
            //     ],
            //   ),
            // ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
