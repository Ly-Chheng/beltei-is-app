import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentAchievementScreen extends StatefulWidget {
  const StudentAchievementScreen({super.key});

  @override
  State<StudentAchievementScreen> createState() => _StudentAchievementScreenState();
}

class _StudentAchievementScreenState extends State<StudentAchievementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'achievements'.tr, context: context),
      body: Center(child: Text('achievements'.tr)),
    );
  }
}
