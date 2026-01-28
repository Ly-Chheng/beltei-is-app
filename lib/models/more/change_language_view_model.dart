import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ChangeLanguageController extends GetxController {
  static ChangeLanguageController instance = Get.find();
  final storage = GetStorage();
  var km = const Locale('km', 'KM');
  var en = const Locale('en', 'US');
  var cn = const Locale('cn', 'CN');

  List languageList = [
    {
      'name': 'ភាសាខ្មែរ',
      'key': ['km', 'KM'],
      'locale': const Locale('km', 'KM'),
      'image': 'assets/images/language/flag_kh.jpg',
    },
    {
      'name': 'English',
      'key': ['en', 'US'],
      'locale': const Locale('en', 'US'),
      'image': 'assets/images/language/flag_en.jpg',
    },
    {
      'name': '中文',
      'key': ['cn', 'CN'],
      'locale': const Locale('cn', 'CN'),
      'image': 'assets/images/language/flag_cn.jpg',
    }
  ];

  // final langs = ['Khmer', 'English'];
  final langs = ['Khmer', 'English', 'Chinese'];

  // final locales = [const Locale('km', 'KM'), const Locale('en', 'US')];
  final locales = [const Locale('km', 'KM'), const Locale('en', 'US'), const Locale('cn', 'CN')];

  Locale _getSaved(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale!;
  }

  // void updateLanguage(String lang) {
  //   print('---====-=-=-=-=----- $lang');
  //   final locale = _getSaved(lang);
  //   if (Get.locale == en) {
  //     Get.updateLocale(km);
  //     storage.write('langCode', 'km');
  //     storage.write('countryCode', 'KM');
  //   } else if (Get.locale == km) {
  //     Get.updateLocale(en);
  //     storage.write('langCode', 'en');
  //     storage.write('countryCode', 'US');
  //   } else {
  //     Get.updateLocale(en);
  //     Get.updateLocale(km);
  //     storage.write('langCode', 'cn');
  //     storage.write('countryCode', 'CN');
  //   }
  //   update();
  //   Get.back();
  //   Get.updateLocale(locale);
  // }

  void updateLanguage(String lang) {
    final locale = _getSaved(lang);

    // Save to local storage
    storage.write('langCode', locale.languageCode);
    storage.write('countryCode', locale.countryCode);

    // Update the app locale
    Get.updateLocale(locale);

    update();
    Get.back();
  }

  String langKey() {
    return Get.locale?.languageCode == 'km'
        ? 'km'
        : Get.locale?.languageCode == 'cn'
            ? 'cn'
            : 'en';
  }
}
