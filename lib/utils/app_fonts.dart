import 'package:beltei_is_app/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppFonts {
  // English Fonts "Roboto"
  String fontEngRegular = 'Poppins-Regular';
  String fontEngMedium = 'Poppins-Medium';
  String fontEngBold = 'Poppins-Bold';

  // Khmer Fonts "Kantumruy"
  String fontKhRegular = 'Battambang-Regular';
  String fontKhMedium = 'Battambang-Medium';
  String fontKhBold = 'Battambang-Bold';

  // Chinese Fonts "Noto Sans SC"
  String fontChiRegular = 'NotoSansSC-Regular';
  String fontChiMedium = 'NotoSansSC-Medium';
  String fontChiBold = 'NotoSansSC-Bold';
}

// Font Family and font weight Custom
class AppFontStyle {
  String fontRegular = Get.locale == const Locale('km', 'KM')
      ? AppFonts().fontKhRegular
      : Get.locale == const Locale('en', 'US')
          ? AppFonts().fontEngRegular
          : AppFonts().fontChiRegular;
  String fontMedium = Get.locale == const Locale('km', 'KM')
      ? AppFonts().fontKhMedium
      : Get.locale == const Locale('en', 'US')
          ? AppFonts().fontEngMedium
          : AppFonts().fontChiMedium;
  String fontBold = Get.locale == const Locale('km', 'KM')
      ? AppFonts().fontKhBold
      : Get.locale == const Locale('en', 'US')
          ? AppFonts().fontEngBold
          : AppFonts().fontChiBold;
}

// Font Size Custom
class AppFontSize {
  late double titleSize;
  late double subTitleSize;
  late double descriptionLargeSize;
  late double normalTextSize;
  late double subNormalSize;
  late double smallSize;

  AppFontSize(BuildContext context) {
    bool isTablet = context.isTablet;

    titleSize = isTablet ? 24 : 20;
    subTitleSize = isTablet ? 22 : 18;
    descriptionLargeSize = isTablet ? 20 : 16;
    normalTextSize = isTablet ? 18 : 14;
    subNormalSize = isTablet ? 16 : 12;
    smallSize = isTablet ? 14 : 10;
  }
}

class AppTextStyle {
  late TextStyle regularTextStyle;
  late TextStyle mediumTextStyle;
  late TextStyle boldTextStyle;
  late TextStyle normalTextStyle;

  AppTextStyle(BuildContext context) {
    regularTextStyle = TextStyle(
      fontSize: AppFontSize(context).normalTextSize,
      fontFamily: AppFontStyle().fontRegular,
      color: AppTheme().textTheme,
    );

    mediumTextStyle = TextStyle(
      fontSize: AppFontSize(context).normalTextSize,
      fontFamily: AppFontStyle().fontMedium,
      color: AppTheme().textTheme,
    );

    boldTextStyle = TextStyle(
      fontSize: AppFontSize(context).normalTextSize,
      fontFamily: AppFontStyle().fontBold,
      color: AppTheme().textTheme,
    );
  }
}
