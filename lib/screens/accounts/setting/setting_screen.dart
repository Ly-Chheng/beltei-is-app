import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/screens/accounts/setting/change_password_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/screens/accounts/parent/e_wallet/pin_code_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCon = Get.put(AuthController());
    final walletPinCon = Get.put(WalletPinController());
    return Scaffold(
      appBar: customAppBar(title: 'ការកំណត់'.tr, context: context),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. SETTINGS GROUP
          _buildGroupWrapper(
            children: [
              _buildSettingItem(
                icon: Icons.lock_outline,
                title: 'change_password'.tr,
                iconColor: AppColor().secondaryColor,
                onTap: () => bottomSheetChangePassword(context),
              ),
              _buildDivider(),
              _buildSettingItem(
                icon: Icons.pin_outlined,
                title: 'ផ្លាស់ប្តូរ PIN',
                iconColor: AppColor().secondaryColor,
                onTap: () => {
                  walletPinCon.nextRoute.value = "/parent/setting/change_pin",
                  PinCodeModal.show(Get.context!),
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 2. ACCOUNTS GROUP
          _buildGroupWrapper(
            children: [
              // Current Active Account
              _buildAccountItem(
                name: "John Doe",
                role: "Student ID: B-12345",
                isActive: true,
              ),
              _buildDivider(),
              // Other Added Account
              _buildAccountItem(
                name: "Sok San",
                role: "Student ID: B-99999",
                isActive: false,
              ),
              _buildDivider(),
              _buildSettingItem(
                icon: Icons.person_add_alt,
                title: 'បន្ថែមគណនីថ្មី',
                iconColor: AppColor().secondaryColor,
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 3. LOGOUT GROUP
          _buildGroupWrapper(
            children: [
              _buildSettingItem(
                icon: Icons.logout,
                title: 'logout'.tr,
                iconColor: AppColor().dangerColor,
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

  // Wrapper for the white rounded cards
  Widget _buildGroupWrapper({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: children),
    );
  }

  // Standard setting row
  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = Colors.lightBlue,
    bool showArrow = true,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title,
          style: TextStyle(
            fontSize: AppFontSize(Get.context!).normalTextSize,
            fontFamily: AppFontStyle().fontMedium,
            color: !showArrow ? iconColor : AppTheme().textTheme,
            letterSpacing: 0,
          )),
      trailing: showArrow ? const Icon(Icons.chevron_right, color: Colors.grey) : null,
      onTap: onTap,
    );
  }

  // Custom row for Accounts
  Widget _buildAccountItem({
    required String name,
    required String role,
    bool isActive = false,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue.shade100,
        child: Text(name[0],
            style: TextStyle(
              fontFamily: AppFontStyle().fontBold,
              fontSize: AppFontSize(Get.context!).subTitleSize,
              color: AppTheme().textTheme,
              letterSpacing: 0,
            )),
      ),
      title: Text(name,
          style: TextStyle(
            fontFamily: AppFontStyle().fontBold,
            fontSize: AppFontSize(Get.context!).normalTextSize,
            color: AppTheme().textTheme,
            letterSpacing: 0,
          )),
      subtitle: Text(
        role,
        style: TextStyle(
          fontFamily: AppFontStyle().fontRegular,
          fontSize: AppFontSize(Get.context!).subNormalSize,
          color: AppColor().secondaryText,
          letterSpacing: 0,
        ),
      ),
      trailing: isActive ? const Icon(Icons.check_circle, color: Colors.green) : Icon(Icons.arrow_forward_ios, size: 16, color: AppColor().secondaryText),
      onTap: () {},
    );
  }

  Widget _buildDivider() {
    return Divider(height: 0.7, indent: 50, endIndent: 10, color: AppTheme().disableTheme.withOpacity(.8));
  }
}
