import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/screens/accounts/parent/dashboard/parent_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/student/dashboard/student_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/teacher/teacher_dashboard.dart';
import 'package:beltei_is_app/screens/auth/auth_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/screens/home/home_screen.dart';
import 'package:beltei_is_app/screens/more/more_screen.dart';

class BottomNavigationBarController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  RxInt selectedIndex = 0.obs;

  final AuthController auth = Get.find<AuthController>();

  bool get hideBottomNav {
    return auth.roleId.value == null && selectedIndex.value == 1;
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  Widget getSelectedScreen(int index) {
    if (index == 1) {
      if (auth.roleId.value == null) {
        return const AuthScreen();
      } else {
        switch (auth.roleId.value) {
          case 0:
            return const StudentDashboard();
          case 1:
            return const ParentDashboard();
          case 2:
            return const TeacherDashboard();
          default:
            return const AuthScreen();
        }
      }
    }

    if (index == 0) return const HomeScreen();
    if (index == 2) return const MoreScreen();
    return const SizedBox();
  }
}
