import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

void showCustomUpgradeDialog(BuildContext context, Upgrader upgrader) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.8),
    builder: (context) {
      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;
      return PopScope(
        canPop: false,
        child: Dialog(
          backgroundColor: Colors.white,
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
                        Text(
                          'version_check'.tr,
                          style: TextStyle(
                            fontSize: AppFontSize(context).subTitleSize,
                            fontFamily: AppFontStyle().fontBold,
                            color: AppColor().darkCard,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),

                        //
                        Text(
                          'version_check_detail'.tr,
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
                            onPressed: () => upgrader.sendUserToAppStore(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor().primaryColor,
                              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              shadowColor: Colors.transparent,
                              overlayColor: AppColor().lightCard,
                            ),
                            child: Text(
                              "update_now".tr,
                              style: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().lightCard,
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
                top: context.isPhone ? -35 : -48,
                child: Container(
                    // padding: const EdgeInsets.all(16),
                    clipBehavior: Clip.antiAlias,
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColor().lightCard, width: 3),
                      borderRadius: BorderRadius.circular(100),
                      color: AppColor().lightCard,
                    ),
                    child: Image.asset(
                      'assets/images/others/notification.gif',
                      fit: BoxFit.cover,
                      height: 50,
                    )),
              ),
            ],
          ),
        ),
      );
    },
  );
}
