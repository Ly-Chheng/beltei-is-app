import 'package:beltei_is_app/screens/my_learning/my_learning_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/screens/home/home_screen.dart';
import 'package:beltei_is_app/screens/more/more_screen.dart';

class BottomNavigationBarController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  RxInt selectedIndex = 0.obs;
  List<Widget> screenWidget = [
    const HomeScreen(),
    // const CourseScreen(),
    const MyLearningScreen(),
    const MoreScreen(),
  ];
}
