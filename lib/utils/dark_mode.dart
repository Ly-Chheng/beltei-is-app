import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/services/themes_services.dart';
import 'package:beltei_is_app/models/more/theme_view_model.dart';

class DarkModeView extends GetView<DarkModeController> {
  @override
  final controller = Get.put(DarkModeController());

  DarkModeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Container(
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
            color: AppColor().warningColor.withOpacity(0.5),
          ),
          child: Icon(Get.isDarkMode ? Icons.dark_mode : Icons.light_mode, color: AppColor().lightCard),
        ),
        title: Text(
          'dark_mode'.tr,
          style: TextStyle(
            fontFamily: AppFontStyle().fontRegular,
            fontSize: AppFontSize(context).normalTextSize,
            color: AppTheme().textTheme,
          ),
        ),
        trailing: GetBuilder<DarkModeController>(
          builder: (_) {
            return Switch.adaptive(
              onChanged: (darkValue) {
                controller.darkToggle(darkValue);
                ThemeService().changeTheme();
              },
              value: controller.darkStatus,
            );
          },
        ),
      ),
    );
  }
}
