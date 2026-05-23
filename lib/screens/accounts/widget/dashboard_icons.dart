import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

CupertinoButton dashboardIcons(
  BuildContext context,
  String iconMenu,
  String labelMenu,
  String routeName,
  String nextRoute, {
  String? otherRoute,
}) {
  final globalCon = Get.put(GlobalController());

  bool isTablet = context.isTablet;
  final screenWidth = MediaQuery.of(context).size.width;
  final listPadding = isTablet ? 20.0 : 12.0;
  final spacing = 8.0;
  double cardWidth = (screenWidth - 3 * listPadding - spacing) / 3;

  return CupertinoButton(
    onPressed: () {
      final walletPinCon = Get.put(WalletPinController());
      globalCon.nextRoute.value = nextRoute;
      globalCon.menusLabel.value = labelMenu;
      if (otherRoute != null && otherRoute.isNotEmpty) {
        globalCon.otherRoute.value = otherRoute;
      }
      if (routeName == 'e_wallet') {
        walletPinCon.nextRoute.value = "/parent/setting/e_wallet";
        walletPinCon.checkAuthAndNavigate();
      } else {
        Get.toNamed(routeName);
      }
    },
    padding: EdgeInsets.zero,
    child: Container(
      width: cardWidth,
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppTheme().cardTheme.withOpacity(.8),
        boxShadow: [
          BoxShadow(
            color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
            offset: Offset(1, 1),
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            // padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              boxShadow: [
                BoxShadow(
                  color: AppColor().darkBackgroundColor.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ]
            ),
            child: Image.asset(iconMenu, width: 50, height: 50),
          ),
          const SizedBox(height: 10),
          Text(
            labelMenu.toString().tr,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).subNormalSize,
              color: AppTheme().textTheme,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    ),
  );
}
