import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/screens/accounts/setting/change_password_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentSettingScreen extends StatelessWidget {
  const StudentSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCon = Get.put(AuthController());

    return Scaffold(
      appBar: customAppBar(title: 'ការកំណត់'.tr, context: context),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildGroupWrapper(
            children: [
              _buildSettingItem(
                icon: Icons.lock_outline,
                title: 'ផ្លាស់ប្តូរពាក្យសម្ងាត់', // Change Password
                iconColor: const Color(0xFF1A5F91),
                onTap: () => bottomSheetChangePassword(context),
              ),
              _buildDivider(),
              _buildSettingItem(
                icon: Icons.timelapse_outlined,
                title: 'សម្អាតទិន្នន័យ', // Clear Data / Cache
                iconColor: const Color(0xFF1A5F91),
                onTap: () => showMessageDialog(context, 'បានសម្អាតទិន្នន័យរួចរាល់'),
              ),
              _buildDivider(),
              _buildSettingItem(
                icon: Icons.delete_outline_rounded,
                title: 'លុបគណនី',
                iconColor: const Color(0xFF1A5F91),
                onTap: () => showMessageDialog(context, 'បានលុបគណនីរួចរាល់'),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // 2. ACTIVE STUDENT PROFILE GROUP
          // _buildGroupWrapper(
          //   children: [
          //     ListTile(
          //       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //       leading: CircleAvatar(
          //         radius: 25,
          //         backgroundColor: AppColor().primaryColor,
          //         backgroundImage: AssetImage('assets/images/student_avatar.png'),
          //       ),
          //       title: Text(
          //         "TEP KUNTHEARYMA",
          //         style: TextStyle(
          //           fontFamily: AppFontStyle().fontBold,
          //           fontSize: AppFontSize(context).normalTextSize,
          //           color: AppTheme().textTheme,
          //         ),
          //       ),
          //       subtitle: Padding(
          //         padding: const EdgeInsets.only(top: 4),
          //         child: Text(
          //           "00090233",
          //           style: TextStyle(
          //             fontFamily: AppFontStyle().fontRegular,
          //             fontSize: AppFontSize(context).subNormalSize,
          //             color: Colors.grey,
          //           ),
          //         ),
          //       ),
          //       trailing: Row(
          //         mainAxisSize: MainAxisSize.min,
          //         children: [
          //           const Icon(Icons.check_circle, color: Colors.green, size: 18),
          //           const SizedBox(width: 6),
          //           Text(
          //             "សិស្ស", // Student Role Tag
          //             style: TextStyle(
          //               fontFamily: AppFontStyle().fontRegular,
          //               fontSize: AppFontSize(context).subNormalSize,
          //               color: Colors.grey,
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),
          // const SizedBox(height: 16),

          // 3. LOGOUT GROUP
          _buildGroupWrapper(
            children: [
              _buildSettingItem(
                icon: Icons.logout_rounded,
                title: 'ចាកចេញ', // Logout
                iconColor: Colors.red,
                showArrow: false,
                onTap: () {
                  authCon.logout();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void showMessageDialog(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(message.tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
              fontSize: AppFontSize(context).normalTextSize,
              letterSpacing: 0,
            )),
        backgroundColor: AppColor().successColor,
        duration: const Duration(seconds: 2)));
  }

  // White Card wrapper matching the UI design shapes
  Widget _buildGroupWrapper({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  // Clean layout list rows matching the screenshot
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required Color iconColor,
    bool showArrow = true,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor, size: 24),
      title: Text(
        title,
        style: TextStyle(
          fontSize: AppFontSize(Get.context!).normalTextSize,
          fontFamily: AppFontStyle().fontMedium,
          color: !showArrow ? Colors.red : AppTheme().textTheme,
          letterSpacing: 0,
        ),
      ),
      trailing: showArrow ? const Icon(Icons.arrow_forward_ios, color: Color(0xFF1A5F91), size: 16) : null,
      onTap: onTap,
    );
  }

  // Border
  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 56, // Push alignment lines past the icons perfectly
      endIndent: 0,
      color: Colors.grey.withOpacity(0.15),
    );
  }
}
