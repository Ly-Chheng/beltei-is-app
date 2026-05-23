import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/screens/accounts/student/dashboard/classroom_data.dart';
import 'package:beltei_is_app/screens/accounts/widget/appbar_widget.dart';
import 'package:beltei_is_app/screens/accounts/widget/dashboard_icons.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final authCon = Get.put(AuthController());
  final studentCon = Get.put(ProfileController());
  final globalCon = Get.put(GlobalController());

  @override
  void initState() {
    final storage = GetStorage();
    final isPasswordChange = storage.read('isPasswordChange');
    if (isPasswordChange != null) {
      globalCon.isPasswordChange.value = isPasswordChange == 'true' ? true : false;
    }

    studentCon.fetchStudentProfile();
    studentCon.fetchStudentProfileSMS();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Obx(() {
            final data = studentCon.studentProfileSMS.value.data;

            final lang = Get.locale?.languageCode ?? 'km';
            final fullname = lang == 'km' ? data?.studentNameKh : data?.studentName;
            final idCard = data?.studentCode ?? '';
            final profile = data?.image ?? '';

            return AppBar(
              title: buildUserProfile(context, fullname ?? '', idCard, profile),
              actions: [buildIconsSettings(context, () => Get.toNamed('/student/setting'))],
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
          ...getClassroomData.map((itemData) {
            final label = itemData['title'];
            final data = itemData['data'];
            final spacing = 8.0;

            return ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: label != '' ? 20.0 : 0, horizontal: 20),
                  child: Text("$label".tr,
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontMedium,
                        fontSize: AppFontSize(context).descriptionLargeSize,
                        color: AppColor().primaryColor,
                      )),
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

                      return dashboardIcons(context, iconMenu, labelMenu, routeName, nextRoute);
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
