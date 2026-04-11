import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

CupertinoButton buildIconsCard(
  BuildContext context,
  String iconMenu,
  String labelMenu,
  String routeName,
) {
  bool isTablet = context.isTablet;
  final screenWidth = MediaQuery.of(context).size.width;
  final listPadding = isTablet ? 20.0 : 12.0;
  final spacing = 8.0;
  double cardWidth = (screenWidth - 3 * listPadding - spacing) / 3;
  return CupertinoButton(
    onPressed: () {
      Get.toNamed(routeName);
    },
    padding: EdgeInsets.zero,
    child: Container(
      width: cardWidth,
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppTheme().cardTheme,
        boxShadow: [
          BoxShadow(
            color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
            offset: Offset(1, 1),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: const Color(0xFF0067F8).withOpacity(0.04),
            ),
            child: Image.asset(iconMenu, width: 35, height: 35),
          ),
          const SizedBox(height: 10),
          Text(
            labelMenu.toString().tr,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).subNormalSize,
              color: AppTheme().textTheme,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    ),
  );
}
