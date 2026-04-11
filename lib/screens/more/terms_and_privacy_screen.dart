import 'package:beltei_is_app/widgets/webview_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsAndPrivacyScreen extends StatefulWidget {
  const TermsAndPrivacyScreen({super.key});

  @override
  State<TermsAndPrivacyScreen> createState() => _TermsAndPrivacyScreenState();
}

class _TermsAndPrivacyScreenState extends State<TermsAndPrivacyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WebviewWidget(
        webUrl: 'https://portal.beltei.net/term_bis#${Get.locale?.languageCode == 'km' ? 'kh' : Get.locale?.languageCode}',
        title: 'terms_and_conditions'.tr,
      ),
    );
  }
}
