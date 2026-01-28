import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

class TokenWatcher {
  final RxString token = ''.obs;
  final storage = GetStorage();

  Future<void> handleLoginByOtherDevices(BuildContext context) async {
    // Remove token and wait a bit
    await GlobalConfig.clearTokens();
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
          insetPadding: EdgeInsets.all(0),
          backgroundColor: AppTheme().cardTheme,
          icon: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColor().secondaryText.withOpacity(.2),
                  borderRadius: BorderRadius.circular(100),
                ),
                width: 60,
                height: 60,
                child: Icon(
                  Icons.phone_iphone_rounded,
                  size: 24,
                ),
              ),
            ],
          ),
          title: Text(
            'security_alert'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).subTitleSize,
              color: AppTheme().textTheme,
              fontFamily: AppFontStyle().fontMedium,
            ),
            textAlign: TextAlign.center,
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
            child: Text(
              'someone_logged_in'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                color: AppColor().secondaryText,
                fontFamily: AppFontStyle().fontRegular,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      handleLogout();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor().dangerColor.withOpacity(0.9),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      "logout".tr,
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
            // SizedBox(height: 3),
          ],
        );
      },
    );
  }

  Future<void> handleLogout() async {
    Get.dialog(
      Center(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppTheme().cardTheme,
          ),
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            color: AppColor().primaryColor,
          ),
        ),
      ),
      barrierDismissible: false,
    );

    // Close loading and navigate
    await Future.delayed(const Duration(seconds: 2));
    Get.back(); // Closes the dialog
    Get.offAll(() => SignInScreen(fromMyLearning: false));
  }
}
