import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:beltei_is_app/utils/app_color.dart';

class ThemeService {
  // light mode color
  final lightTheme = ThemeData.light().copyWith(
    hintColor: AppColor().lightText,
    scaffoldBackgroundColor: AppColor().lightBackgroundColor,
    primaryColor: AppColor().primaryColor,
    cardColor: AppColor().lightCard,
    shadowColor: AppColor().lightCard,
    hoverColor: AppColor().infoColor,
    highlightColor: AppColor().lightBorder,
  );

  // dark mode color
  final darkTheme = ThemeData.dark().copyWith(
    hintColor: AppColor().darkText,
    scaffoldBackgroundColor: AppColor().darkBackgroundColor,
    primaryColor: AppColor().primaryColor,
    cardColor: AppColor().darkCard,
    shadowColor: AppColor().darkCard,
    hoverColor: AppColor().infoColor,
    highlightColor: AppColor().darkBorder,
  );

  final _getStorage = GetStorage();
  final _darkThemeKey = 'isDarkTheme';

  void saveThemeData(bool isDarkMode) {
    _getStorage.write(_darkThemeKey, isDarkMode);
  }

  bool isSavedDarkMode() {
    return _getStorage.read(_darkThemeKey) ?? false;
  }

  ThemeMode getThemeMode() {
    return isSavedDarkMode() ? ThemeMode.dark : ThemeMode.light;
  }

  void changeTheme() {
    Get.changeThemeMode(isSavedDarkMode() ? ThemeMode.light : ThemeMode.dark);
    saveThemeData(!isSavedDarkMode());
  }
}
