import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget languageIconViewWidget(BuildContext context) {
  return Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: Image.asset(
          Get.locale == const Locale('km', 'KM')
              ? 'assets/images/language/flag_kh.jpg'
              : Get.locale == const Locale('en', 'US')
                  ? 'assets/images/language/flag_en.jpg'
                  : 'assets/images/language/flag_cn.jpg',
          fit: BoxFit.cover,
          width: context.isTablet ? 32 : 28,
          height: context.isTablet ? 32 : 28,
        ),
      ),
      SizedBox(width: 10),
      Text(
        Get.locale == const Locale('km', 'KM')
            ? 'ភាសាខ្មែរ'
            : Get.locale == const Locale('en', 'US')
                ? 'English'
                : '中文',
        style: TextStyle(
          color: AppTheme().textTheme,
          fontFamily: AppFontStyle().fontRegular,
          fontSize: AppFontSize(context).normalTextSize,
        ),
      ),
    ],
  );
}
