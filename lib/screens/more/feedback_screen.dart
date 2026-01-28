import 'package:beltei_is_app/controllers/more/feedback_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController feedbackController = TextEditingController();

  final FeedbackController _feedbackController = Get.put(FeedbackController());

  @override
  void dispose() {
    feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();

    await _feedbackController.handleFeedback(feedbackController.text.trim());

    final response = _feedbackController.feedback.value;

    if (response.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.message, color: AppColor().lightCard),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  response.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 3),
        ),
      );

      feedbackController.clear();
      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().dangerColor,
          content: Row(
            children: [
              Icon(Icons.info, color: AppColor().lightCard),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  response.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR
        appBar: AppBar(
          title: Text(
            'feedback'.tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).titleSize,
              color: AppColor().lightCard,
            ),
          ),
          centerTitle: false,
          backgroundColor: AppColor().primaryColor,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColor().lightCard),
        ),

        // BODY
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                'feedback_title'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).titleSize,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 10),

              // Description
              Text(
                'feedback_description'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppColor().secondaryText,
                ),
              ),
              const SizedBox(height: 20),

              // TextField
              TextField(
                controller: feedbackController,
                onChanged: (_) => setState(() {}),
                cursorColor: AppColor().primaryColor,
                maxLines: 8,
                decoration: InputDecoration(
                  hintText: 'enter_ur_feedback'.tr,
                  hintStyle: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontRegular,
                    color: AppColor().secondaryText,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: AppColor().secondaryText.withOpacity(0.5),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: AppColor().secondaryText.withOpacity(0.5),
                    ),
                  ),
                ),
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontRegular,
                  color: AppTheme().textTheme,
                ),
              ),
              const SizedBox(height: 20),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: feedbackController.text.trim().isNotEmpty ? () => _submitFeedback(context) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: feedbackController.text.trim().isNotEmpty ? AppColor().primaryColor : AppTheme().disableTheme.withOpacity(0.8),
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    shadowColor: Get.isDarkMode ? Colors.black12 : const Color(0xFF9DB2CE).withOpacity(0.5),
                  ),
                  child: Text(
                    'submit'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
