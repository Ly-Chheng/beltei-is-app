import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

ElevatedButton customTextButton({
  required BuildContext context,
  required String title,
  IconData? icon,
  bool isIconAfterLabel = false,
  required void Function()? onPressed,
  bool? isBorder = false,
  Color? titleColor,
  Color? backgroundColor,
  bool? isloading = false,
  int? duration = 2,
  double? borderRadius,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius ?? 16)),
      side: isBorder == true ? BorderSide(color: AppColor().primaryColor, width: 1) : null,
      shadowColor: Colors.transparent,
    ),
    child: isloading == true
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColor().lightCard),
                  strokeWidth: 4,
                ),
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (icon != null && !isIconAfterLabel) ...[
                Icon(
                  icon,
                  size: 24,
                  color: titleColor ?? AppColor().primaryColor,
                ),
                SizedBox(width: 8),
              ],
              Text(
                title.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).descriptionLargeSize,
                  color: titleColor ?? AppColor().primaryColor,
                  fontFamily: AppFontStyle().fontMedium,
                ),
                textAlign: TextAlign.center,
              ),
              if (icon != null && isIconAfterLabel) ...[
                SizedBox(width: 8),
                Icon(
                  icon,
                  size: 24,
                  color: titleColor ?? AppColor().primaryColor,
                ),
              ],
            ],
          ),
  );
}
