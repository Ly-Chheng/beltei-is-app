import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/screens/accounts/widget/appbar_widget.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  final authCon = Get.put(AuthController());
  final studentCon = Get.put(ProfileController());
  final globalCon = Get.put(GlobalController());

  @override
  void initState() {
    super.initState();
    studentCon.fetchStudentProfile();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Obx(() {
            final data = studentCon.studentProfile.value.data;
            final fullname = data?.fullName ?? '';
            final idCard = data?.idCard ?? '';
            final profile = data?.photo ?? '';

            return AppBar(
              title: buildUserProfile(context, fullname, idCard, profile),
              actions: [buildIconsSettings(context, () => authCon.logout())],
              toolbarHeight: 100,
              automaticallyImplyLeading: false,
              backgroundColor: AppColor().primaryColor,
              elevation: 2,
              shadowColor: AppTheme().disableDarkerTheme,
            );
          })),
      body: Center(
        child: Text('Teacher Dashboard'),
      ),
    );
  }
}
