import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget collapeExpandWidget({
  required BuildContext context,
  required String title,
  required String description,
}) {
  return Container(
    clipBehavior: Clip.antiAlias,
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
          offset: Offset(2, 2),
          blurRadius: 8,
        ),
      ],
    ),
    child: ExpansionTile(
      initiallyExpanded: false,
      textColor: AppColor().secondaryColor,
      iconColor: AppColor().primaryColor,
      backgroundColor: AppTheme().cardTheme,
      collapsedBackgroundColor: AppTheme().cardTheme,
      collapsedShape: Border(),
      collapsedIconColor: AppColor().secondaryText,
      shape: Border(),
      tilePadding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      title: Text(title,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            fontSize: AppFontSize(context).normalTextSize,
          )),
      children: [
        Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 16),
          child: Text(
            description,
            style: TextStyle(
              fontFamily: AppFontStyle().fontRegular,
              fontSize: AppFontSize(context).normalTextSize,
              color: AppTheme().textTheme,
              height: 1.5,
            ),
            textAlign: TextAlign.left,
          ),
        ),
      ],
    ),
  );
}
