import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget noDataWidget(BuildContext context) {
  return ListView(
    // 🛠 គន្លឹះសំខាន់៖ បង្ខំឱ្យអាចអូសទាញ (Scroll) បានជានិច្ច ដើម្បីឱ្យ CustomRefreshDataWidget ដំណើរការ
    physics: const AlwaysScrollableScrollPhysics(),
    children: [
      Container(
        // កំណត់កម្ពស់ឱ្យសមរម្យ (ប្រហែល ៧០% នៃកម្ពស់អេក្រង់) ដើម្បីរុញ Content ឱ្យនៅចំកណ្តាលស្អាត
        height: MediaQuery.of(context).size.height * 0.7,
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Lottie Animation (ទុកដូចដើម)
            // Lottie.asset(
            //   'assets/images/others/no_data.json',
            //   repeat: true,
            //   reverse: true,
            //   animate: true,
            //   width: 160,
            //   height: 160,
            // ),
            Image.asset('assets/images/others/empty.png', width: 200),
            const SizedBox(height: 20),
            Text(
              'no_data'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                fontFamily: AppFontStyle().fontRegular,
                color: AppColor().secondaryText,
              ),
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    ],
  );
}

// Loading widget for specific use cases
Widget noDataTextWidget(BuildContext context) {
  return Center(
    child: Text(
      'no_data'.tr,
      style: TextStyle(
        fontSize: AppFontSize(context).normalTextSize,
        color: AppColor().secondaryText,
        fontFamily: AppFontStyle().fontRegular,
      ),
      textAlign: TextAlign.center,
    ),
  );
}
