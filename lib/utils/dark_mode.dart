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
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Row(
        children: [
          Icon(Get.isDarkMode ? Icons.dark_mode_outlined : Icons.light_mode_outlined, color: AppColor().secondaryColor, size: 26),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              'dark_mode'.tr,
              style: TextStyle(
                fontFamily: AppFontStyle().fontMedium,
                fontSize: AppFontSize(context).normalTextSize,
                color: AppTheme().textTheme,
                letterSpacing: 0,
              ),
            ),
          ),
          GetBuilder<DarkModeController>(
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
        ],
      ),
    );
  }
}
