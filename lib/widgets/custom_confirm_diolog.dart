import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> customConfirmDiolog({
  void Function()? onTapCancel,

  // required
  required BuildContext context,
  required String title,
  required String subTitle,
  required IconData icons,
  required Color color,
  required void Function()? onTapConfirm,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
        ),
        insetPadding: EdgeInsets.all(0),
        backgroundColor: AppTheme().cardTheme,
        contentPadding: EdgeInsets.only(left: 24, right: 24, top: 10, bottom: 12),
        icon: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: color.withOpacity(.1),
                borderRadius: BorderRadius.circular(100),
              ),
              width: 60,
              height: 60,
              child: Icon(icons, size: 24, color: color),
            ),
          ],
        ),
        title: title.isNotEmpty
            ? Text(title.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).subTitleSize,
                  color: AppTheme().textTheme,
                  fontFamily: AppFontStyle().fontMedium,
                ),
                textAlign: TextAlign.center)
            : null,
        content: SizedBox(
            width: MediaQuery.of(context).size.width * (context.isTablet ? 0.5 : 0.65),
            child: Text(
              subTitle,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                color: AppColor().secondaryText,
                fontFamily: AppFontStyle().fontRegular,
              ),
              textAlign: TextAlign.center,
            )),
        actions: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onTapCancel ??
                      () {
                        Navigator.pop(context);
                      },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme().disableTheme,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    "cancel".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: Get.isDarkMode ? AppColor().lightCard : AppColor().secondaryText,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: onTapConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color.withOpacity(0.9),
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    title.isNotEmpty ? title.tr : "yes".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
