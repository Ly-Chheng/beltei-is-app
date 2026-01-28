import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/auth/change_password_controller.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _oldPassword = TextEditingController();
  final TextEditingController _newPassword = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  RxBool isCurrentPasswordVisible = false.obs;
  RxBool isNewPasswordVisible = false.obs;
  RxBool isConfirmPasswordVisible = false.obs;
  final ChangePasswordController _changePasswordController = Get.put(ChangePasswordController());

  Future<void> validateAndChangePassword(BuildContext context) async {
    await _changePasswordController.changePasswords(_oldPassword.text, _newPassword.text, _confirmPassword.text, context);
    if (_changePasswordController.changePassword.value.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.login_rounded, color: AppColor().lightCard),
              SizedBox(width: 20),
              Flexible(
                child: Text(
                  _changePasswordController.changePassword.value.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );

      await GlobalConfig.clearTokens();

      // Close loading and navigate
      // Get.back(); // Closes the dialog
      // Get.offAll(() => SignInScreen());
      await Future.delayed(Duration(seconds: 1));
      showLogoutDialog(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().dangerColor,
          content: Row(
            children: [
              Icon(Icons.cancel_rounded, color: AppColor().lightCard),
              SizedBox(width: 20),
              Flexible(
                child: Text(
                  _changePasswordController.changePassword.value.message.toString(),
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  void showLogoutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
          insetPadding: EdgeInsets.all(0),
          backgroundColor: AppTheme().cardTheme,
          icon: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColor().secondaryText.withOpacity(.2),
                  borderRadius: BorderRadius.circular(100),
                ),
                width: 60,
                height: 60,
                child: Icon(
                  Icons.info_outline_rounded,
                  size: 24,
                ),
              ),
            ],
          ),
          title: Text(
            'warning'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).subTitleSize,
              color: AppTheme().textTheme,
              fontFamily: AppFontStyle().fontMedium,
            ),
            textAlign: TextAlign.center,
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * (context.isTablet ? .5 : .7),
            child: Text(
              're_login_msg'.tr,
              style: TextStyle(
                fontSize: AppFontSize(context).normalTextSize,
                color: AppColor().secondaryText,
                fontFamily: AppFontStyle().fontRegular,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      handleLogout();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor().dangerColor.withOpacity(0.9),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      "logout".tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        color: AppColor().lightCard,
                        fontFamily: AppFontStyle().fontMedium,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // SizedBox(height: 3),
          ],
        );
      },
    );
  }

  Future<void> handleLogout() async {
    Get.dialog(
      Center(
        child: Container(
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppTheme().cardTheme,
          ),
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            strokeWidth: 5,
            strokeCap: StrokeCap.round,
            color: AppColor().primaryColor,
          ),
        ),
      ),
      barrierDismissible: false,
    );

    // Remove token and wait a bit
    await Future.delayed(const Duration(seconds: 2));
    await GlobalConfig.clearTokens();
    // Close loading and navigate
    Get.back(); // Closes the dialog
    Get.offAll(() => SignInScreen(fromMyLearning: false));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        //* App Bar Section
        appBar: AppBar(
          title: Text(
            'change_password'.tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).titleSize,
              color: AppColor().lightCard,
            ),
          ),
          backgroundColor: AppColor().primaryColor,
          scrolledUnderElevation: 0,
          elevation: 0,
          automaticallyImplyLeading: true,
          centerTitle: false,
          iconTheme: IconThemeData(color: AppColor().lightCard),
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //* Header
              Center(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor().primaryColor.withOpacity(0.1),
                  ),
                  child: Icon(
                    Icons.lock,
                    size: 60,
                    color: AppColor().primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'update_your_password'.tr,
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontMedium,
                    fontSize: AppFontSize(context).titleSize,
                    color: AppTheme().textTheme,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'keep_your_account_secure'.tr,
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontRegular,
                    fontSize: AppFontSize(context).normalTextSize,
                    color: AppColor().secondaryText,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              //* Current Password
              const SizedBox(height: 8),
              Obx(() => TextField(
                    onChanged: (value) => _oldPassword.text = value,
                    controller: _oldPassword,
                    obscureText: !isCurrentPasswordVisible.value,
                    cursorColor: AppColor().primaryColor,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      filled: true,
                      fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                      labelText: 'current_password'.tr,
                      labelStyle: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontRegular,
                        color: AppColor().secondaryText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isCurrentPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                          color: AppColor().secondaryText,
                        ),
                        onPressed: () {
                          isCurrentPasswordVisible.toggle();
                        },
                      ),
                    ),
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme,
                    ),
                  )),
              const SizedBox(height: 16),

              //* New Password
              Obx(() => TextField(
                    onChanged: (value) => _newPassword.text = value,
                    obscureText: !isNewPasswordVisible.value,
                    controller: _newPassword,
                    cursorColor: AppColor().primaryColor,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      filled: true,
                      fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                      labelText: 'new_password'.tr,
                      labelStyle: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontRegular,
                        color: AppColor().secondaryText,
                      ),
                      hintStyle: TextStyle(
                        fontFamily: AppFontStyle().fontRegular,
                        fontSize: AppFontSize(context).normalTextSize,
                        color: AppColor().secondaryText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isNewPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                          color: AppColor().secondaryText,
                        ),
                        onPressed: () {
                          isNewPasswordVisible.toggle();
                        },
                      ),
                    ),
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme,
                    ),
                  )),
              const SizedBox(height: 16),

              //* Confirm New Password
              Obx(() => TextField(
                    onChanged: (value) => _confirmPassword.text = value,
                    obscureText: !isConfirmPasswordVisible.value,
                    cursorColor: AppColor().primaryColor,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      filled: true,
                      fillColor: Get.isDarkMode ? AppColor().darkCard.withOpacity(.5) : AppColor().lightBorder.withOpacity(0.6),
                      labelText: 'confirm_new_password'.tr,
                      labelStyle: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        fontFamily: AppFontStyle().fontRegular,
                        color: AppColor().secondaryText,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isConfirmPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                          color: AppColor().secondaryText,
                        ),
                        onPressed: () {
                          isConfirmPasswordVisible.toggle();
                        },
                      ),
                    ),
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppTheme().textTheme,
                    ),
                  )),
              const SizedBox(height: 32),

              //* Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    validateAndChangePassword(context);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: context.isTablet ? 16 : 12),
                    backgroundColor: AppColor().primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'save'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
