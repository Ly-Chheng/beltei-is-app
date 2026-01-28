import 'package:beltei_is_app/controllers/more/terms_condition_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsAndPrivacyScreen extends StatefulWidget {
  final String type;
  const TermsAndPrivacyScreen({super.key, required this.type});

  @override
  State<TermsAndPrivacyScreen> createState() => _TermsAndPrivacyScreenState();
}

class _TermsAndPrivacyScreenState extends State<TermsAndPrivacyScreen> {
  final termsConditionController = Get.put(TermsConditionController());

  @override
  void initState() {
    Get.find<TermsConditionController>().handleTermsCondition();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.type == 'terms' ? 'terms_and_conditions'.tr : 'privacy_and_policy'.tr;
    return Scaffold(
      appBar: customAppBar(title: title, context: context),
      body: Obx(() {
        final data = termsConditionController.termsCondition.value.data;
        final statusCode = termsConditionController.termsCondition.value.code;
        if (data == null) return loadingWidget(context);
        if (statusCode == 404 || widget.type == 'terms' ? data.termCondition!.isEmpty : data.privacy!.isEmpty) return noDataWidget(context);
        if (statusCode != 200) return loadingWidget(context);
        final content = widget.type == 'terms' ? data.termCondition : data.privacy;

        return ListView(
          padding: EdgeInsets.all(12),
          children: [
            Text(
              content ?? '',
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                fontFamily: AppFontStyle().fontRegular,
                color: AppTheme().textTheme,
              ),
            ),
            SizedBox(height: 100),
          ],
        );
      }),
    );
  }
}
