import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppColor {
  // main color
  // Color primaryColor = const Color(0xFF025599);
  Color primaryColor = const Color(0xFF3465F4);
  Color secondaryColor = const Color(0xFFF9BF05);
  // light colors
  Color lightBackgroundColor = const Color(0xFFF9F9F9);
  // Color lightBackgroundColor = const Color(0xFFF8FCFF);
  Color lightCard = const Color(0xFFFFFFFF);
  Color lightText = const Color(0xFF212121);
  Color lightBorder = const Color(0xFFF0F2F6);
  Color lightActive = const Color(0xFFF1F9FF);
  Color lightSkeletonBaseColor = const Color(0xFFF0F2F6);
  Color lightSkeletonHighlightColor = Color.fromARGB(255, 233, 235, 237);

  // Dark colors
  Color darkBackgroundColor = const Color(0xFF121212);
  Color darkCard = const Color(0xFF1E1E1E);
  Color darkText = const Color(0xFFE0E0E0);
  Color darkBorder = const Color(0xFF282727);
  Color darkActive = const Color(0xFF2A3336);
  Color darkSkeletonBaseColor = const Color(0xFF404040);
  Color darkSkeletonHighlightColor = Colors.grey[700]!;
  // other​ secondary
  Color secondaryText = const Color(0xFFAAAAAA);
  Color lightDisableColor = const Color(0xFFEEEEEE);
  Color darkDisableColor = const Color(0xFF525252);
  Color darkDisableDarkerColor = const Color.fromARGB(255, 65, 65, 65);
  Color lightDisablLighterColor = const Color.fromARGB(255, 218, 218, 218);

  Color infoColor = const Color(0xFF2196F3);
  Color infoColor10 = const Color(0xFF2196F3).withOpacity(0.1);
  Color successColor = const Color(0xFF4CAF50);
  Color successColor10 = const Color(0xFF4CAF50).withOpacity(0.1);
  Color warningColor = const Color(0xFFFFC107);
  Color warningColor10 = const Color(0xFFFFC107).withOpacity(0.1);
  Color warningNewsColor = const Color.fromARGB(255, 255, 208, 66);
  Color progress = const Color.fromARGB(255, 217, 149, 0);
  Color dangerColor = const Color(0xFFF44336);
  Color dangerColor10 = const Color(0xFFF44336).withOpacity(0.1);

  // Press or hover
  Color hoverPrimaryColor = const Color.fromARGB(255, 33, 73, 185);
  Color hoverSecondaryColor = const Color(0xFFFB9811);
}

class AppTheme {
  Color backgroundTheme = Get.isDarkMode ? AppColor().darkBackgroundColor : AppColor().lightBackgroundColor;
  Color cardTheme = Get.isDarkMode ? AppColor().darkCard : AppColor().lightCard;
  Color textTheme = Get.isDarkMode ? AppColor().darkText : AppColor().lightText;
  Color borderTheme = Get.isDarkMode ? AppColor().darkBorder : AppColor().lightBorder;
  Color disableTheme = Get.isDarkMode ? AppColor().darkDisableColor : AppColor().lightDisableColor;
  Color disableDarkerTheme = Get.isDarkMode ? AppColor().darkDisableDarkerColor : AppColor().lightDisablLighterColor;
  Color activeTheme = Get.isDarkMode ? AppColor().darkActive : AppColor().lightActive;
  Color skeletonbaseColorTheme = Get.isDarkMode ? Color(0xFF404040) : Color(0xFFF0F2F6);
  Color skeletonhighlightColorTheme = Get.isDarkMode ? Colors.grey[700]! : Color.fromARGB(255, 233, 235, 237);
}
