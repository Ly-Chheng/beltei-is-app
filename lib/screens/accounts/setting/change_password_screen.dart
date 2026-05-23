import 'package:beltei_is_app/controllers/auth/change_password_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<dynamic> bottomSheetChangePassword(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
    builder: (context) => const ChangePasswordScreen(),
  );
}

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final changePasswordCon = Get.put(ChangePasswordController());
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final storage = GetStorage();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  // Track button activation state
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    // Add listeners to validate inputs on every keystroke
    _currentPasswordController.addListener(_validateForm);
    _newPasswordController.addListener(_validateForm);
    _confirmPasswordController.addListener(_validateForm);
  }

  @override
  void dispose() {
    // Clean up listeners and controllers
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Check if all fields have input text
  void _validateForm() {
    final isValid = _currentPasswordController.text.isNotEmpty && _newPasswordController.text.isNotEmpty && _confirmPasswordController.text.isNotEmpty;

    if (isValid != _isButtonEnabled) {
      setState(() {
        _isButtonEnabled = isValid;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 24, top: 10, right: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            alignment: Alignment.center,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: AppTheme().textTheme.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Center(
            child: Text(
              'change_password'.tr,
              style: TextStyle(
                color: const Color(0xFF1A5F91),
                fontFamily: AppFontStyle().fontBold,
                fontSize: AppFontSize(context).subTitleSize,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // current password
          _buildPasswordField(
            label: 'current_password',
            hint: 'enter_current_password',
            prefixIcon: Icons.lock_rounded,
            isObscured: _obscureCurrent,
            controller: _currentPasswordController,
            onToggle: () => setState(() => _obscureCurrent = !_obscureCurrent),
          ),
          const SizedBox(height: 20),

          // new password
          _buildPasswordField(
            label: 'new_password',
            hint: 'enter_new_password',
            prefixIcon: Icons.vpn_key_rounded,
            isObscured: _obscureNew,
            controller: _newPasswordController,
            onToggle: () => setState(() => _obscureNew = !_obscureNew),
          ),
          const SizedBox(height: 20),

          // confirm password
          _buildPasswordField(
            label: 'confirm_new_password',
            hint: 'enter_confirm_password',
            prefixIcon: Icons.verified_user_rounded,
            isObscured: _obscureConfirm,
            controller: _confirmPasswordController,
            onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
          ),
          const SizedBox(height: 35),

          // submit button
          Obx(() {
            return SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                // Setting onPressed to null when form is invalid or backend is loading disables the button automatically
                onPressed: (_isButtonEnabled && !changePasswordCon.isLoading.value)
                    ? () {
                        String currentPassword = _currentPasswordController.text;
                        String newPassword = _newPasswordController.text;
                        String confirmPassword = _confirmPasswordController.text;
                        final accountId = storage.read('accountId');

                        if (accountId == '0') {
                          changePasswordCon.studentChangePasswords(currentPassword, newPassword, confirmPassword, context);
                        } else {
                          changePasswordCon.parentChangePasswords(currentPassword, newPassword, confirmPassword, context);
                        }
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor().primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColor().primaryColor.withOpacity(0.4), // Lightened background color when disabled
                  disabledForegroundColor: Colors.white.withOpacity(0.6),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: changePasswordCon.isLoading.value
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3, strokeCap: StrokeCap.round))
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'submit'.tr,
                            style: TextStyle(
                              fontSize: AppFontSize(context).normalTextSize,
                              fontFamily: AppFontStyle().fontMedium,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_ios, size: 14),
                        ],
                      ),
              ),
            );
          })
        ],
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required String hint,
    required IconData prefixIcon,
    required bool isObscured,
    required TextEditingController controller,
    required VoidCallback onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.tr,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            fontSize: AppFontSize(context).normalTextSize,
            color: AppTheme().textTheme,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          obscureText: isObscured,
          controller: controller,
          cursorColor: AppColor().primaryColor,
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontMedium,
            letterSpacing: 0,
          ),
          decoration: InputDecoration(
            hintText: hint.tr,
            hintStyle: TextStyle(color: AppTheme().textTheme.withOpacity(0.5), fontSize: 14, fontFamily: AppFontStyle().fontRegular),
            filled: true,
            fillColor: AppTheme().disableTheme.withOpacity(.6),
            prefixIcon: Icon(prefixIcon, color: const Color(0xFF1A5F91), size: 22),
            suffixIcon: IconButton(
              icon: Icon(
                isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                size: 20,
                color: Colors.grey,
              ),
              onPressed: onToggle,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
