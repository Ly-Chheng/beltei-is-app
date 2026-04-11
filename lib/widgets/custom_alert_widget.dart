import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

void customAlert({
  required BuildContext context,
  required String desc,
  required VoidCallback onPressed,
  String? title,
  String? buttonText,
  Color? color,
  IconData? icon,
  Image? iconImage,
  Lottie? lottieIcon,
  bool? isDialogDismissible,
}) {
  showDialog(
    context: context,
    barrierDismissible: isDialogDismissible ?? true,
    barrierColor: Colors.black.withOpacity(0.5),
    builder: (context) {
      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;
      return PopScope(
        canPop: false,
        child: Dialog(
          backgroundColor: AppTheme().cardTheme,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
          insetPadding: EdgeInsets.symmetric(
            horizontal: screenWidth * (context.isPhone ? 0.1 : 0.25),
            vertical: screenHeight * (context.isPhone ? 0.1 : 0.25),
          ),
          child: Stack(
            alignment: AlignmentGeometry.center,
            clipBehavior: Clip.none,
            children: [
              Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    color: AppColor().lightCard,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        //
                        SizedBox(height: 65),
                        if (title != null)
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: AppFontSize(context).subTitleSize,
                              fontFamily: AppFontStyle().fontBold,
                              color: AppColor().darkCard,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        SizedBox(height: 10),

                        Text(
                          desc,
                          style: TextStyle(
                            fontSize: AppFontSize(context).normalTextSize,
                            fontFamily: AppFontStyle().fontRegular,
                            color: AppColor().secondaryText,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: onPressed,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: color?.withOpacity(.1) ?? AppColor().secondaryColor.withOpacity(.1),
                              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              shadowColor: Colors.transparent,
                              overlayColor: AppColor().lightCard,
                            ),
                            child: Text(
                              buttonText ?? 'ok'.tr,
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                color: color ?? AppColor().primaryColor,
                                fontFamily: AppFontStyle().fontMedium,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  )),
              Positioned(
                top: context.isPhone ? -25 : -48,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor().lightCard, width: 3),
                    borderRadius: BorderRadius.circular(100),
                    color: AppColor().lightCard,
                  ),
                  child: iconImage != null
                      ? Image.asset(
                          'assets/images/others/notification.gif',
                          fit: BoxFit.cover,
                          height: 50,
                        )
                      : lottieIcon != null
                          ? Lottie.asset(
                              'assets/images/others/notification.json',
                              fit: BoxFit.cover,
                              height: 50,
                            )
                          : Icon(icon ?? Icons.warning_rounded, size: 50, color: color ?? AppColor().primaryColor),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
