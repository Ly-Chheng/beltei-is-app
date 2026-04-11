import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final studentData = Get.find<ProfileController>().studentProfileSMS.value;
    final student = studentData.data;

    return Scaffold(
      backgroundColor: Get.isDarkMode ? Colors.black : const Color(0xFFF8F9FA),
      appBar: customAppBar(title: 'profile'.tr, context: context),
      body: student == null
          ? noDataWidget(context)
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildProfileHeader(student.image ?? ''),
                  const SizedBox(height: 30),

                  // Section 1: Personal Information
                  _buildSectionCard(
                    title: "persion_info".tr,
                    children: [
                      _buildViewRow(label: 'name_kh', value: student.studentNameKh ?? '', icon: Icons.person_outline_rounded),
                      _buildDivider(),
                      _buildViewRow(label: 'name_en', value: student.studentName ?? '', icon: Icons.person_outline_rounded),
                      _buildDivider(),
                      _buildViewRow(label: 'gender', value: student.gender ?? '', icon: Icons.wc_rounded),
                      _buildDivider(),
                      _buildViewRow(label: 'date_of_birth', value: student.dateOfBirth ?? '', icon: Icons.calendar_month_rounded),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Section 2: Academic Info
                  _buildSectionCard(
                    title: "academic_info".tr,
                    children: [
                      _buildViewRow(label: 'student_id', value: student.studentCode ?? '', icon: Icons.badge_outlined),
                      _buildDivider(),
                      _buildViewRow(label: 'grade_level', value: student.gradeLevel ?? '', icon: Icons.bar_chart_rounded),
                      _buildDivider(),
                      _buildViewRow(label: 'campuses', value: student.schoolName ?? '', icon: Icons.location_city_rounded),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Section 3: Contact & Other
                  _buildSectionCard(
                    title: "other_info".tr,
                    children: [
                      _buildViewRow(label: 'phone_number', value: student.phone ?? '', icon: Icons.phone_android_rounded),
                      _buildDivider(),
                      _buildViewRow(label: 'occupation', value: student.occupation ?? '', icon: Icons.work_outline_rounded),
                    ],
                  ),
                ],
              ),
            ),
    );
  }

  // --- Profile Header (Static) ---
  Widget _buildProfileHeader(String profile) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [AppColor().primaryColor, Colors.blue.shade300]),
          ),
          child: CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            child: customImageView(imageUrl: profile, radius: 100),
          ),
        ),
      ],
    );
  }

  // --- View Only Row (Replaces TextField) ---
  Widget _buildViewRow({required String label, required String value, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColor().primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColor().primaryColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.tr,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColor().secondaryText,
                    fontFamily: AppFontStyle().fontRegular,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: AppFontSize(Get.context!).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppTheme().textTheme,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().secondaryText,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Get.isDarkMode ? AppColor().darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildDivider() => Divider(height: 1, indent: 60, color: Colors.grey.withOpacity(0.08));
}
