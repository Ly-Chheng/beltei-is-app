import 'dart:io';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/auth/sign_up_controller.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/screens/bottomNavigation/bottom_navigation_bar.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:beltei_is_app/widgets/language_icon_view_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:device_info_plus/device_info_plus.dart';

class SignUpScreen extends StatefulWidget {
  final bool fromSignIn;
  const SignUpScreen({super.key, required this.fromSignIn});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _signUpController = Get.put(SignUpController());
  bool isSecure = true;
  bool isSecureConfirm = true;
  RxBool isAcceptTerms = false.obs;
  final int _maxLength = 25;
  final int _maxLengthLastName = 25;
  final TextEditingController _firstname = TextEditingController();
  final TextEditingController _lastname = TextEditingController();
  final TextEditingController _emailPhone = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();

  // deivce info
  RxString deviceId = ''.obs;
  RxString deviceName = ''.obs;
  RxString platform = ''.obs;
  RxString deviceVersion = ''.obs;

  // Validation
  RxBool isfirstnameBlank = false.obs;
  RxBool islastnameOver = false.obs;
  RxBool isemailPhoneBlank = false.obs;
  RxBool ispasswordBlank = false.obs;
  RxBool isconfirmPasswordBlank = false.obs;
  RxBool isEmailSyntaxInvalid = false.obs;

  // password length
  RxBool isPasswordLength = false.obs;
  RxBool isConfirmPasswordLength = false.obs;

  // password match
  RxBool isPasswordMatch = false.obs;

  // input icon
  final Rx<IconData> inputIcon = Icons.email.obs;
  RxString emailPhoneType = ''.obs;

  @override
  void initState() {
    super.initState();
    _firstname.addListener(() => setState(() {}));
    _lastname.addListener(() => setState(() {}));
    getDeviceInfo();
  }

  Future<void> getDeviceInfo() async {
    try {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;

        final String fullDeviceName = "${androidInfo.brand} ${androidInfo.device} (${androidInfo.model})";
        deviceId.value = androidInfo.id;
        deviceName.value = fullDeviceName;
        platform.value = 'android';
        deviceVersion.value = androidInfo.version.release;
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;

        deviceId.value = iosInfo.identifierForVendor ?? '';
        deviceName.value = iosInfo.modelName;
        platform.value = 'ios';
        deviceVersion.value = iosInfo.systemVersion;
      }
    } catch (e) {
      debugPrint("--------------- $e");
    }
  }

  void checkAllFieldFilled() {
    // Reset all error states first
    isfirstnameBlank.value = false;
    isemailPhoneBlank.value = false;
    ispasswordBlank.value = false;
    isconfirmPasswordBlank.value = false;
    isPasswordLength.value = false;
    isConfirmPasswordLength.value = false;
    isEmailSyntaxInvalid.value = false;

    final firstname = _firstname.text.trim();
    final lastname = _lastname.text.trim();
    final emailPhone = _emailPhone.text.trim();
    final password = _password.text.trim();
    final confirmPassword = _confirmPassword.text.trim();

    // Validate each field
    if (firstname.isEmpty || firstname.length > _maxLength) isfirstnameBlank.value = true;
    if (lastname.length > _maxLength) islastnameOver.value = true;
    if (emailPhone.isEmpty) {
      isemailPhoneBlank.value = true;
      isEmailSyntaxInvalid.value = false; // no need to show syntax error yet
    } else {
      isemailPhoneBlank.value = false;

      // Check only when user types at least 2 characters
      if (emailPhone.startsWith("0") && emailPhone.length == 1 || emailPhone.length < 9) {
        isEmailSyntaxInvalid.value = true;
        inputIcon.value = Icons.info;
      } else if (emailPhone.length == 9 || emailPhone.length == 10) {
        isEmailSyntaxInvalid.value = false;
        emailPhoneType.value = 'phone';
      } else if (!isValidEmail(emailPhone) && !isPhoneNumber(emailPhone)) {
        isEmailSyntaxInvalid.value = true;
      } else {
        isEmailSyntaxInvalid.value = false;
      }
    }

    if (password.isEmpty) {
      ispasswordBlank.value = true;
    } else if (password.length < 6) {
      isPasswordLength.value = true;
    }

    if (confirmPassword.isEmpty) {
      isconfirmPasswordBlank.value = true;
    } else if (confirmPassword.length < 6) {
      isConfirmPasswordLength.value = true;
    }

    // Optional: check if password and confirm password match
    if (!ispasswordBlank.value && !isconfirmPasswordBlank.value && !isfirstnameBlank.value && (!isemailPhoneBlank.value || !isEmailSyntaxInvalid.value)) {
      // Show password mismatch alert or variable
      if (password != confirmPassword) {
        Get.snackbar(
          '',
          '',
          forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
          reverseAnimationCurve: Curves.fastLinearToSlowEaseIn,
          titleText: Text(
            'warning'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).descriptionLargeSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
            ),
          ),
          messageText: Text(
            'password_not_match'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: AppColor().lightCard,
            ),
          ),
          backgroundColor: AppColor().dangerColor.withOpacity(0.8),
          colorText: Colors.white,
        );
        return;
      }
    }

    // All valid → go to Verify OTP screen
    if (!isfirstnameBlank.value && !islastnameOver.value && !isemailPhoneBlank.value && !ispasswordBlank.value && !isconfirmPasswordBlank.value && !isPasswordLength.value && !isEmailSyntaxInvalid.value) {
      handleSignup(context);
    }
  }

  // FUNCTION HANDLE SIGNUP
  Future<void> handleSignup(BuildContext context) async {
    showLoadingDialog();
    await Future.delayed(Duration(milliseconds: 500));
    await _signUpController.signUpAccount(
      _firstname.text,
      _lastname.text,
      _emailPhone.text,
      _password.text,
      _confirmPassword.text,
      emailPhoneType.value,
      deviceId.value,
    );
    Get.back();
    if (_signUpController.signup.value.code == 200) {
      final accessToken = _signUpController.signup.value.data!.accessToken;
      final refreshToken = _signUpController.signup.value.data!.refreshToken;

      await GlobalConfig.saveTokens(
        valueAccess: accessToken ?? "",
        valueRefresh: refreshToken ?? "",
      );

      Get.offAll(() => BottomNavigationBarScreen());
    } else {
      Get.snackbar(
        '',
        '',
        forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
        reverseAnimationCurve: Curves.fastLinearToSlowEaseIn,
        titleText: Text(
          'fail'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).descriptionLargeSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
        ),
        messageText: Text(
          _signUpController.signup.value.message ?? 'somethingWrong'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontRegular,
            color: AppColor().lightCard,
          ),
        ),
        backgroundColor: AppColor().dangerColor.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
  }

  bool isValidEmail(String input) {
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    return emailRegex.hasMatch(input);
  }

  bool isPhoneNumber(String input) {
    final trimmed = input.trim();
    final formatOnlyRegex = RegExp(r'^0\d{0,9}$'); // Allow typing from 0 to 10 digits
    final repeatedDigitsRegex = RegExp(r'^(\d)\1{1,9}$');
    return formatOnlyRegex.hasMatch(trimmed) && !repeatedDigitsRegex.hasMatch(trimmed);
  }

  void handleFirstName(String value) {
    final firstName = value.trim();
    if (firstName.isEmpty) {
      isfirstnameBlank.value = true;
    } else if (firstName.length > _maxLength) {
      isfirstnameBlank.value = true;
    } else {
      isfirstnameBlank.value = false;
    }
  }

  void handleLastName(String value) {
    final lastName = value.trim();
    if (lastName.length > _maxLengthLastName) {
      islastnameOver.value = true;
    } else {
      islastnameOver.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          // extendBodyBehindAppBar: true,
          // resizeToAvoidBottomInset: true,

          // App Bar Block
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            forceMaterialTransparency: true,
            automaticallyImplyLeading: true,
            systemOverlayStyle: Get.isDarkMode
                ? SystemUiOverlayStyle.light.copyWith(
                    statusBarColor: Colors.transparent,
                    systemNavigationBarIconBrightness: Brightness.light,
                  )
                : SystemUiOverlayStyle.dark.copyWith(
                    statusBarColor: Colors.transparent,
                    systemNavigationBarIconBrightness: Brightness.dark,
                  ),
            actions: [
              //! Change Language Button
              GetBuilder<ChangeLanguageController>(
                  init: ChangeLanguageController(),
                  builder: (contexts) {
                    return GestureDetector(
                      onTap: () {
                        buildLanguageDialog(context);
                      },
                      child: Container(
                        // padding: EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.05),
                        margin: EdgeInsets.only(right: MediaQuery.of(context).size.width * 0.05),
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppTheme().disableTheme.withOpacity(!context.isDarkMode ? .7 : .2),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: languageIconViewWidget(context),
                      ),
                    );
                  }),
            ],
          ),

          // Body scree Block
          body: Obx(() {
            return ListView(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: context.isTablet ? MainAxisAlignment.start : MainAxisAlignment.center,
                      children: [
                        // Title Block
                        SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'signup'.tr,
                                style: TextStyle(
                                  fontSize: context.isTablet ? 48 : 42,
                                  fontFamily: AppFontStyle().fontBold,
                                  color: AppTheme().textTheme,
                                ),
                              ),
                              SizedBox(height: 5),
                              // Description Block
                              Text(
                                'signup_msg'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).descriptionLargeSize,
                                  fontFamily: AppFontStyle().fontRegular,
                                  color: AppColor().secondaryText,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 40),
                            ],
                          ),
                        ),

                        // ---------------------------------- FIRST NAME ----------------------------------
                        TextField(
                          controller: _firstname,
                          cursorColor: AppTheme().textTheme,
                          onChanged: (value) {
                            handleFirstName(value);
                          },
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(_maxLength, maxLengthEnforcement: MaxLengthEnforcement.enforced),
                            FilteringTextInputFormatter.allow(RegExp(r'[\p{Script=Khmer}\p{Script=Han}a-zA-Z0-9 ]', unicode: true)),
                          ],
                          autocorrect: false,
                          decoration: InputDecoration(
                            counterText: '',
                            contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                              child: Icon(Icons.person_3_rounded, size: 24, color: AppColor().primaryColor),
                            ),
                            suffix: Text(
                              '${_firstname.text.length} / $_maxLength', // 2. Custom suffix counter
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            label: labelInTextField(context, 'first_name'.tr, true),
                            labelStyle: textFieldStyle(context, AppColor().secondaryText, AppFontSize(context).normalTextSize),
                            enabledBorder: textFieldBorder(context, isfirstnameBlank.value),
                            focusedBorder: textFieldBorder(context, isfirstnameBlank.value),
                          ),
                          style: textFieldStyle(context, AppTheme().textTheme, AppFontSize(context).normalTextSize),
                        ),
                        SizedBox(height: 10),

                        // ---------------------------------- LAST NAME ----------------------------------
                        TextField(
                          controller: _lastname,
                          cursorColor: AppTheme().textTheme,
                          onChanged: (value) => handleLastName(value),
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(_maxLengthLastName, maxLengthEnforcement: MaxLengthEnforcement.enforced),
                            FilteringTextInputFormatter.allow(RegExp(r'[\p{Script=Khmer}\p{Script=Han}a-zA-Z0-9 ]', unicode: true)),
                          ],
                          autocorrect: false,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                              child: Icon(Icons.person_3_rounded, size: 24, color: AppColor().primaryColor),
                            ),
                            suffix: Text(
                              '${_lastname.text.length} / $_maxLengthLastName', // 2. Custom suffix counter
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            // Label in text field
                            label: labelInTextField(context, 'last_name'.tr, false),
                            labelStyle: textFieldStyle(context, AppColor().secondaryText, AppFontSize(context).normalTextSize),
                            enabledBorder: textFieldBorder(context, islastnameOver.value),
                            focusedBorder: textFieldBorder(context, islastnameOver.value),
                          ),
                          style: textFieldStyle(context, AppTheme().textTheme, AppFontSize(context).normalTextSize),
                        ),
                        SizedBox(height: 10),

                        // ---------------------------------- EMAIL & PHONE NUMBER ----------------------------------
                        Obx(() => TextField(
                              controller: _emailPhone,
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (value) {
                                final input = value.trim();

                                if (input.isEmpty) {
                                  isemailPhoneBlank.value = true;
                                  isEmailSyntaxInvalid.value = false;
                                } else {
                                  isemailPhoneBlank.value = false;

                                  if (isValidEmail(input)) {
                                    isEmailSyntaxInvalid.value = false;
                                    inputIcon.value = Icons.email;
                                    emailPhoneType.value = 'email';
                                  } else if (input.startsWith("0") && input.length == 1) {
                                    isEmailSyntaxInvalid.value = false;
                                    inputIcon.value = Icons.error;
                                    emailPhoneType.value = 'phone';
                                  } else if (isPhoneNumber(input) && (input.length == 9 || input.length == 10)) {
                                    if (input.length >= 2 && input[1] == '0') {
                                      isEmailSyntaxInvalid.value = true;
                                      inputIcon.value = Icons.error;
                                    } else {
                                      isEmailSyntaxInvalid.value = false;
                                      inputIcon.value = Icons.phone;
                                      emailPhoneType.value = 'phone';
                                    }
                                  } else {
                                    isEmailSyntaxInvalid.value = false;
                                    inputIcon.value = Icons.error;
                                    emailPhoneType.value = '';
                                  }
                                }
                              },
                              buildCounter: (
                                BuildContext context, {
                                required int currentLength,
                                required bool isFocused,
                                required int? maxLength,
                              }) =>
                                  null,
                              maxLength: isPhoneNumber(_emailPhone.text) ? 10 : 255,
                              maxLengthEnforcement: MaxLengthEnforcement.enforced,
                              cursorColor: AppTheme().textTheme,
                              style: textFieldStyle(context, AppTheme().textTheme, AppFontSize(context).normalTextSize),
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                                  child: Icon(inputIcon.value, size: 24, color: AppColor().primaryColor),
                                ),
                                helperText: isEmailSyntaxInvalid.value ? 'invalid_email_or_phone_format'.tr : null,
                                helperStyle: textFieldStyle(context, AppColor().dangerColor, AppFontSize(context).subNormalSize),
                                label: labelInTextField(context, 'email_phone'.tr, true),
                                labelStyle: textFieldStyle(context, AppColor().secondaryText, AppFontSize(context).normalTextSize),
                                enabledBorder: textFieldBorder(context, isemailPhoneBlank.value || isEmailSyntaxInvalid.value),
                                focusedBorder: textFieldBorder(context, isemailPhoneBlank.value || isEmailSyntaxInvalid.value),
                              ),
                            )),

                        SizedBox(height: 10),

                        // ---------------------------------- PASSWORD ----------------------------------
                        TextField(
                            controller: _password,
                            cursorColor: AppTheme().textTheme,
                            obscureText: isSecure,
                            onChanged: (value) {
                              final password = value.trim();

                              if (password.isEmpty) {
                                ispasswordBlank.value = true;
                              } else if (password.length >= 6) {
                                isPasswordLength.value = false;
                              } else {
                                ispasswordBlank.value = false;
                              }
                            },
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                                child: Icon(Icons.lock, size: 24, color: AppColor().primaryColor),
                              ),
                              suffixIcon: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  overlayColor: Colors.transparent,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.0),
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    isSecure = !isSecure;
                                  });
                                },
                                child: Icon(isSecure ? Icons.visibility_off : Icons.visibility, size: 24, color: AppColor().secondaryText.withOpacity(.8)),
                              ),
                              // validate password length
                              helperText: isPasswordLength.value ? "password_must_be_longer".tr : null,
                              helperStyle: textFieldStyle(context, AppColor().dangerColor, AppFontSize(context).subNormalSize),
                              // Label in text field
                              label: labelInTextField(context, 'password'.tr, true),
                              labelStyle: textFieldStyle(context, AppColor().secondaryText, AppFontSize(context).normalTextSize),
                              enabledBorder: textFieldBorder(context, ispasswordBlank.value || isPasswordLength.value),
                              focusedBorder: textFieldBorder(context, ispasswordBlank.value || isPasswordLength.value),
                            ),
                            style: textFieldStyle(context, AppTheme().textTheme, AppFontSize(context).normalTextSize)),
                        SizedBox(height: 10),

                        // ---------------------------------- CONFIRM PASSWORD ----------------------------------
                        TextField(
                          controller: _confirmPassword,
                          cursorColor: AppTheme().textTheme,
                          onChanged: (value) {
                            final confirmPassword = value.trim();

                            if (confirmPassword.isEmpty) {
                              isconfirmPasswordBlank.value = true;
                            } else if (confirmPassword.length >= 6) {
                              isConfirmPasswordLength.value = false;
                            } else {
                              isconfirmPasswordBlank.value = false;
                            }
                          },
                          obscureText: isSecureConfirm,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                              child: Icon(Icons.lock, size: 24, color: AppColor().primaryColor),
                            ),
                            suffixIcon: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                overlayColor: Colors.transparent,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  isSecureConfirm = !isSecureConfirm;
                                });
                              },
                              child: Icon(
                                isSecureConfirm ? Icons.visibility_off : Icons.visibility,
                                size: 24,
                                color: AppColor().secondaryText.withOpacity(0.8),
                              ),
                            ),
                            // Label in text field
                            helperText: isConfirmPasswordLength.value ? "confirm_password_must_be_longer".tr : null,
                            helperStyle: textFieldStyle(context, AppColor().dangerColor, AppFontSize(context).subNormalSize),
                            label: labelInTextField(context, 'confirm_password'.tr, true),
                            labelStyle: textFieldStyle(context, AppColor().secondaryText, AppFontSize(context).normalTextSize),
                            enabledBorder: textFieldBorder(context, isconfirmPasswordBlank.value || isConfirmPasswordLength.value),
                            focusedBorder: textFieldBorder(context, isconfirmPasswordBlank.value || isConfirmPasswordLength.value),
                          ),
                          style: textFieldStyle(context, AppTheme().textTheme, AppFontSize(context).normalTextSize),
                        ),
                        SizedBox(height: 22),

                        // ---------------------------------- Accept Terms and Conditions ----------------------------------
                        Obx(
                          () => Row(
                            children: [
                              // button check box
                              Checkbox(
                                value: isAcceptTerms.value,
                                onChanged: (value) {
                                  isAcceptTerms.value = value!;
                                },
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                activeColor: AppColor().primaryColor,
                                checkColor: AppColor().lightCard,
                              ),
                              // Text description
                              Expanded(
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                    text: "${'have_read_and_agree'.tr} ",
                                    style: TextStyle(
                                      fontSize: AppFontSize(context).normalTextSize,
                                      fontFamily: AppFontStyle().fontRegular,
                                      color: AppTheme().textTheme,
                                    ),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.to(() => TermsAndPrivacyScreen(type: 'terms'));
                                      },
                                    text: 'terms_and_conditions'.tr,
                                    style: TextStyle(
                                      fontSize: AppFontSize(context).normalTextSize,
                                      fontFamily: AppFontStyle().fontRegular,
                                      color: AppColor().primaryColor,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColor().primaryColor,
                                    ),
                                  ),
                                  TextSpan(
                                    text: " ${'and'.tr} ",
                                    style: TextStyle(
                                      fontSize: AppFontSize(context).normalTextSize,
                                      fontFamily: AppFontStyle().fontRegular,
                                      color: AppTheme().textTheme,
                                    ),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.to(() => TermsAndPrivacyScreen(type: 'privacy'));
                                      },
                                    text: "${'privacy_and_policy'.tr} ",
                                    style: TextStyle(
                                      fontSize: AppFontSize(context).normalTextSize,
                                      fontFamily: AppFontStyle().fontRegular,
                                      color: AppColor().primaryColor,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColor().primaryColor,
                                    ),
                                  ),
                                ])),
                              )
                            ],
                          ),
                        ),
                        SizedBox(height: context.isTablet ? 30 : 14),

                        // Button Sign up
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isAcceptTerms.value ? () => checkAllFieldFilled() : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor().primaryColor,
                                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                shadowColor: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.5),
                              ),
                              child: Text(
                                "signup".tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).descriptionLargeSize,
                                  color: AppColor().lightCard,
                                  fontFamily: AppFontStyle().fontMedium,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: context.isTablet ? 40 : 24),

                        // Or Sign In with
                        // Stack(
                        //   alignment: Alignment.center,
                        //   children: [
                        //     Divider(),
                        //     Positioned(
                        //       // bottom: 1,
                        //       child: Container(
                        //         padding: EdgeInsets.only(left: 10, right: 10, top: 2, bottom: 6),
                        //         color: AppTheme().backgroundTheme,
                        //         child: Text(
                        //           'or_signup'.tr,
                        //           style: TextStyle(
                        //             fontSize: AppFontSize(context).normalTextSize,
                        //             fontFamily: AppFontStyle().fontRegular,
                        //             color: AppColor().secondaryText,
                        //           ),
                        //         ),
                        //       ),
                        //     )
                        //   ],
                        // ),
                        // SizedBox(height: context.isTablet ? 40 : 24),

                        // Third Party block
                        // InkWell(
                        //   splashColor: AppColor().secondaryText.withOpacity(0.2),
                        //   highlightColor: AppColor().secondaryText.withOpacity(0.1),
                        //   borderRadius: BorderRadius.circular(16),
                        //   onTap: () {
                        //     handleGoogleLogin(context);
                        //   },
                        //   child: Container(
                        //     alignment: Alignment.center,
                        //     width: double.infinity,
                        //     padding: EdgeInsets.all(10),
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(16.0),
                        //       border: Border.all(width: 1, color: AppColor().secondaryText.withOpacity(0.4)),
                        //       // color: Get.isDarkMode ? AppColor().lightCard : AppColor().lightBackgroundColor,
                        //     ),
                        //     child: Row(
                        //       mainAxisSize: MainAxisSize.min,
                        //       children: [
                        //         Image.asset(
                        //           'assets/images/auth/google.png',
                        //           fit: BoxFit.contain,
                        //           width: 26,
                        //           height: 26,
                        //         ),
                        //         SizedBox(width: 8),
                        //         Text(
                        //           'continue_with_google'.tr,
                        //           style: TextStyle(
                        //             fontSize: AppFontSize(context).descriptionLargeSize,
                        //             color: AppTheme().textTheme,
                        //             fontFamily: AppFontStyle().fontMedium,
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        SizedBox(height: context.isTablet ? 40 : 24),

                        // Don't have any account block
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'already_have_acc'.tr,
                              style: textFieldStyle(context, AppColor().secondaryText, AppFontSize(context).normalTextSize),
                            ),
                            SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                Get.back();
                                if (widget.fromSignIn) {
                                } else {
                                  Get.off(() => SignInScreen(fromMyLearning: false));
                                }
                              },
                              child: Text(
                                'signin'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).normalTextSize,
                                  fontFamily: AppFontStyle().fontRegular,
                                  color: AppColor().primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: context.isTablet ? 24 : 15),
                      ],
                    ),
                  ),
                ),
              ],
            );
          })),
    );
  }
}

// LABEL IN TEXT FIELD
RichText labelInTextField(BuildContext context, String text, bool isRequired) {
  return RichText(
    text: TextSpan(
      text: text,
      style: TextStyle(
        fontSize: AppFontSize(context).normalTextSize,
        fontFamily: AppFontStyle().fontRegular,
        color: AppColor().secondaryText,
      ),
      children: [
        if (isRequired) TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
        if (!isRequired) TextSpan(text: ' (${"optional".tr})', style: TextStyle(color: AppColor().secondaryText)),
      ],
    ),
  );
}

// TEXT FIELD STYLE
TextStyle textFieldStyle(BuildContext context, Color color, double fontSize) {
  return TextStyle(
    fontSize: fontSize,
    fontFamily: AppFontStyle().fontRegular,
    color: color,
  );
}

// OUTLINE BORDER
OutlineInputBorder textFieldBorder(BuildContext context, bool isRequired) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(16.0),
    borderSide: BorderSide(
      color: isRequired ? AppColor().dangerColor : AppColor().secondaryText.withOpacity(0.5),
      width: 1.0,
    ),
  );
}
