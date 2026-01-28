import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar({
  required BuildContext context,
  required String title,
  IconData? icon,
  Color? backgroundColor,
}) {
  return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: backgroundColor ?? AppColor().dangerColor,
    content: Row(
      children: [
        Icon(icon ?? Icons.shopping_cart_outlined, color: AppColor().lightCard),
        SizedBox(width: 20),
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
            ),
          ),
        ),
      ],
    ),
    duration: Duration(seconds: 3),
  ));
}
