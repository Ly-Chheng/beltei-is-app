import 'dart:io';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';

AppBar customAppBar({
  required String title,
  final Color? backgroundColor,
  final Color? leadingColor,
  final Color? titleColor,
  final Widget? leading,
  final bool addShadow = true,
  List<Widget>? actions,
  PreferredSize? bottomWidget,
  required BuildContext context,
  final bool isLeading = true,
  void Function()? onTap,
}) {
  return AppBar(
    centerTitle: true,
    backgroundColor: backgroundColor ?? AppColor().primaryColor,
    title: Text(
      title,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: AppColor().lightCard,
        fontSize: AppFontSize(context).subTitleSize,
        fontFamily: AppFontStyle().fontMedium,
        letterSpacing: 0,
      ),
    ),
    automaticallyImplyLeading: false,
    scrolledUnderElevation: 2,
    shadowColor: addShadow ? AppColor().primaryColor : Colors.transparent,
    elevation: 1,
    leading: isLeading
        ? GestureDetector(
            onTap: onTap ?? () => Navigator.pop(context),
            child: Icon(
              Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios,
              color: leadingColor ?? Colors.white,
            ),
          )
        : leading,
    actions: actions,
    bottom: bottomWidget,
  );
}
