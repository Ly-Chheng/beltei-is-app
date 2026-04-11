import 'package:beltei_is_app/controllers/more/about_us_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  final AboutUsController aboutUsController = Get.put(AboutUsController());

  @override
  void initState() {
    Get.find<AboutUsController>().fetchAboutUs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      //* App Bar
      appBar: AppBar(
        title: Text(
          'about'.tr,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            fontSize: AppFontSize(context).titleSize,
            color: AppColor().lightCard,
          ),
        ),
        backgroundColor: AppColor().primaryColor,
        scrolledUnderElevation: 0,
        elevation: 0,
        automaticallyImplyLeading: true,
        centerTitle: false,
        iconTheme: IconThemeData(color: AppColor().lightCard),
      ),

      //* Body
      body: Obx(() {
        final aboutUsData = aboutUsController.about.value.data;
        final statusCode = aboutUsController.about.value.code;
        final language = Get.locale!.languageCode;

        return aboutUsData == null
            ? statusCode == 404
                ? noDataWidget(context)
                : loadingWidget(context)
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //* Header Image/Icon
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 36),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColor().hoverPrimaryColor, AppColor().secondaryColor],
                        ),
                      ),
                      child: Image.asset('assets/images/auth/logo&name.png', height: 170),
                    ),
                    Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 12),
                          Text(
                            "${language == 'km' ? aboutUsData.first.descKh : aboutUsData.first.descEng}",
                            style: TextStyle(fontFamily: AppFontStyle().fontRegular, fontSize: AppFontSize(context).normalTextSize, color: AppTheme().textTheme, height: 1.8, letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    )
                  ],
                ),
              );
      }),
    );
  }
}
