import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

Widget noDataWidget(BuildContext context) {
  return Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Lottie Animation
        Lottie.asset(
          'assets/images/others/no_data.json',
          repeat: true,
          reverse: true,
          animate: true,
          width: 160,
          height: 160,
        ),
        Text('no_data'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: AppColor().secondaryText,
            ))
      ],
    ),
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
