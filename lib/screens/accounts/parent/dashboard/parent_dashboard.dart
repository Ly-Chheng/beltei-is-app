import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/screens/accounts/parent/dashboard/parent_data.dart';
import 'package:beltei_is_app/screens/accounts/setting/setting_screen.dart';
import 'package:beltei_is_app/screens/accounts/widget/appbar_widget.dart';
import 'package:beltei_is_app/screens/accounts/widget/dashboard_icons.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentDashboard extends StatefulWidget {
  const ParentDashboard({super.key});

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard> {
  final parentCon = Get.put(ProfileController());
  final authCon = Get.put(AuthController());
  final globalCon = Get.put(GlobalController());

  @override
  void initState() {
    super.initState();
    parentCon.fetchParentProfileSMS();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Obx(() {
            final data = parentCon.parentProfileSMS.value.data;

            final parentName = data != null && data.fatherName!.isNotEmpty ? data.fatherName : data?.motherName;
            final parentId = data?.familyCode ?? '';
            final profile = data != null && data.fatherImage!.isNotEmpty ? data.fatherImage : data?.motherImage;

            globalCon.fatherImage.value = data == null ? '' : data.fatherImage ?? '';
            globalCon.fatherName.value = data == null ? '' : data.fatherName ?? '';
            globalCon.motherImage.value = data == null ? '' : data.motherImage ?? '';
            globalCon.motherName.value = data == null ? '' : data.motherName ?? '';
            globalCon.parentId.value = data == null ? '' : data.familyCode ?? '';

            return AppBar(
              title: buildUserProfile(context, parentName ?? '', parentId, profile ?? ''),
              actions: [buildIconsSettings(context, () => Get.to(() => const SettingScreen()))],
              toolbarHeight: 100,
              automaticallyImplyLeading: false,
              backgroundColor: AppColor().primaryColor,
              elevation: 2,
              shadowColor: AppTheme().disableDarkerTheme,
            );
          })),

      // Body Section
      body: ListView(
        children: [
          ...classroom.map((itemData) {
            final label = itemData['title'];
            final data = itemData['data'];
            final spacing = 8.0;

            return ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: label != '' ? 20.0 : 0, horizontal: 20),
                  child: Row(
                    children: [
                      label != '' ? Icon(Icons.grid_view_rounded, color: AppTheme().textTheme, size: 20) : const SizedBox(),
                      const SizedBox(width: 8),
                      Text("$label".tr,
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontBold,
                            fontSize: AppFontSize(context).descriptionLargeSize,
                            color: AppTheme().textTheme,
                          )),
                    ],
                  ),
                ),
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  alignment: WrapAlignment.center,
                  children: [
                    ...data.map((menus) {
                      final iconMenu = menus['image'] ?? '';
                      final labelMenu = menus['label'] ?? '';
                      final routeName = menus['routeName'] ?? '';
                      final nextRoute = menus['nextRoute'] ?? '/';
                      final otherRoute = menus['otherRoute'] ?? '';

                      return dashboardIcons(context, iconMenu, labelMenu, routeName, nextRoute, otherRoute: otherRoute);
                    })
                  ],
                ),
              ],
            );
          })
        ],
      ),
    );
  }
}
