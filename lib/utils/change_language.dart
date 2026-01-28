import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';

class ChangeLanguageView extends GetView<ChangeLanguageController> {
  const ChangeLanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return GetBuilder<ChangeLanguageController>(
      init: ChangeLanguageController(),
      builder: (controller) {
        return GestureDetector(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              color: Theme.of(context).cardColor,
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: isTablet ? 3 : 0),
              leading: Container(
                width: isTablet ? 45 : 40,
                height: isTablet ? 45 : 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColor().infoColor.withOpacity(0.5),
                ),
                child: Icon(Icons.translate, color: AppColor().lightCard),
              ),
              title: Text(
                'change_language'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontRegular,
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppTheme().textTheme,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 5),
                  Text(
                    getLanguageText(Get.locale!),
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).subNormalSize,
                      color: AppColor().secondaryText,
                    ),
                  ),
                  Icon(Icons.chevron_right, size: 24, color: AppColor().secondaryText),
                ],
              ),
            ),
          ),
          onTap: () {
            buildLanguageDialog(context);
          },
        );
      },
    );
  }
}

String getLanguageText(Locale locale) {
  switch (locale.toString()) {
    case 'km_KM':
      return 'ភាសាខ្មែរ';
    case 'en_US':
      return 'English';
    case 'cn_CN':
      return '中文';
    default:
      return 'Unknown';
  }
}

String getImageLangugae(Locale locale) {
  switch (locale.toString()) {
    case 'km_KM':
      return 'assets/images/language/flag_kh.jpg';
    case 'en_US':
      return 'assets/images/language/flag_en.jpg';
    case 'cn_CN':
      return 'assets/images/language/flag_cn.jpg';
    default:
      return 'assets/images/language/flag_kh.jpg';
  }
}

//! Modal Change Language
void buildLanguageDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    constraints: BoxConstraints(maxWidth: double.infinity),
    builder: (builder) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppTheme().cardTheme,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          padding: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 12),
          child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                    color: Colors.white,
                    border: Border.all(
                      color: AppColor().secondaryText,
                      width: 3.0,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              'chg_lang_msg'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).titleSize,
                fontFamily: AppFontStyle().fontMedium,
                color: AppTheme().textTheme,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'reset_password_description'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                fontFamily: AppFontStyle().fontRegular,
                color: AppColor().secondaryText,
              ),
            ),

            // Change Language Button
            GetBuilder<ChangeLanguageController>(
              init: ChangeLanguageController(),
              builder: (controller) {
                return Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 20),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final storage = Get.locale;
                      final languageItem = controller.languageList[index];
                      bool isSelected = storage == languageItem['locale'];
                      return GestureDetector(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                          margin: EdgeInsets.only(bottom: 7),
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: isSelected ? AppColor().primaryColor.withOpacity(.4) : Colors.transparent,
                            ),
                            color: AppTheme().backgroundTheme,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: Image.asset(
                                        controller.languageList[index]['image'],
                                        width: context.isPhone ? 30 : 40,
                                        height: context.isPhone ? 30 : 40,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      controller.languageList[index]['name'],
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontRegular,
                                        fontSize: context.isPhone ? 14 : 18,
                                        color: AppTheme().textTheme,
                                        fontFamilyFallback: [languageItem['key'] == 'en' ? 'Poppins-Regular' : 'Battambang-Regular'],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.radio_button_checked,
                                size: context.isPhone ? 22 : 26,
                                color: isSelected ? AppColor().primaryColor.withOpacity(.8) : Colors.transparent,
                              ),
                            ],
                          ),
                        ),
                        onTap: () {
                          controller.updateLanguage(controller.langs[index]);
                        },
                      );
                    },
                    itemCount: controller.languageList.length,
                  ),
                );
              },
            ),
          ]),
        ),
      );
    },
  );
}
