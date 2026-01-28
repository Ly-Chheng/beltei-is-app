import 'dart:io';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/auth/login_controller.dart';
import 'package:beltei_is_app/controllers/auth/request_otp_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/screens/auth/sign_up_screen.dart';
import 'package:beltei_is_app/screens/auth/verify_otp_screen.dart';
import 'package:beltei_is_app/screens/bottomNavigation/bottom_navigation_bar.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:beltei_is_app/widgets/language_icon_view_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SignInScreen extends StatefulWidget {
  final bool fromMyLearning;
  const SignInScreen({super.key, required this.fromMyLearning});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool isSecure = true;
  final LoginController _loginController = Get.put(LoginController());
  final RequestOptController _requestOptController = Get.put(RequestOptController());
  final _controllerEmailPhone = TextEditingController();
  final _controllerPassword = TextEditingController();
  late FocusNode _emailFocusNode;
  late FocusNode _passwordFocusNode;

  // deivce info
  RxString deviceId = ''.obs;
  RxString deviceName = ''.obs;
  RxString platform = ''.obs;
  RxString deviceVersion = ''.obs;

  // Password and email phone
  Rx<String> emailPhone = ''.obs;
  Rx<String> password = ''.obs;

  // Validation
  RxBool isEmailSyntaxInvalid = false.obs;

  // input icon
  final Rx<IconData> inputIcon = Icons.email.obs;
  RxString emailPhoneType = ''.obs;

  @override
  void initState() {
    getDeviceInfo();
    if (_controllerEmailPhone.text.isNotEmpty && _controllerPassword.text.isNotEmpty) {
      isEmailSyntaxInvalid.value = false;
    }
    _emailFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();
    super.initState();
  }

  // Function handle login
  Future<void> handleLogin(BuildContext context) async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceId.value = androidInfo.id.toString(); // or use androidInfo.androidId
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceId.value = iosInfo.identifierForVendor ?? '';
    }

    await _loginController.loginAccount(
      emailPhone: _controllerEmailPhone.text,
      password: _controllerPassword.text,
      deviceId: deviceId.value,
    );

    if (_loginController.login.value.code == 200) {
      final accessToken = _loginController.login.value.data!.accessToken;
      final refreshToken = _loginController.login.value.data!.refreshToken;

      await GlobalConfig.saveTokens(
        valueAccess: accessToken ?? "",
        valueRefresh: refreshToken ?? "",
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.login_rounded, color: AppColor().lightCard),
              SizedBox(width: 20),
              Text(
                _loginController.errorMessage.value,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppColor().lightCard,
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 3),
        ),
      );
      await Get.offAll(() => BottomNavigationBarScreen());
    } else {
      Get.snackbar(
        '',
        '',
        duration: Duration(seconds: 3),
        animationDuration: Duration(milliseconds: 300),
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
          _loginController.errorMessage.value,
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

  // Function handle request OTP
  Future<void> handleRequestOPT(BuildContext context) async {
    showLoadingDialog();
    await Future.delayed(Duration(seconds: 1));
    await _requestOptController.getOTPrequest(
      _controllerEmailPhone.text,
      emailPhoneType.value,
      deviceId.value,
      deviceName.value,
      platform.value,
      deviceVersion.value,
    );
    Get.back();
    if (_requestOptController.requestOPT.value.code == 200) {
      Navigator.pop(context);
      Get.to(() => VerifyOPTScreen(emailPhone: _controllerEmailPhone.text, emailPhoneType: emailPhoneType.value));
    } else {
      Get.snackbar(
        '',
        '',
        duration: Duration(seconds: 3),
        animationDuration: Duration(milliseconds: 300),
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
          _requestOptController.requestOPT.value.message ?? 'somethingWrong'.tr,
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

  @override
  void dispose() {
    _controllerEmailPhone.clear();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          resizeToAvoidBottomInset: true,
          extendBodyBehindAppBar: true,

          // App Bar Block
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            forceMaterialTransparency: true,
            automaticallyImplyLeading: widget.fromMyLearning,
            systemOverlayStyle: Get.isDarkMode
                ? SystemUiOverlayStyle.light.copyWith(
                    statusBarColor: Colors.transparent,
                    systemNavigationBarIconBrightness: Brightness.light,
                  )
                : SystemUiOverlayStyle.dark.copyWith(
                    statusBarColor: Colors.transparent,
                    systemNavigationBarIconBrightness: Brightness.dark,
                  ),
            leading: widget.fromMyLearning
                ? null
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () => {
                          GetStorage().write('isSkip', true),
                          Get.off(() => const BottomNavigationBarScreen()),
                        },
                        child: Container(
                          margin: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.08),
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme().disableTheme.withOpacity(!context.isDarkMode ? .7 : .2),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(
                            'skip'.tr,
                            style: TextStyle(
                              fontSize: AppFontSize(context).descriptionLargeSize,
                              fontFamily: AppFontStyle().fontRegular,
                              color: AppTheme().textTheme,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
            leadingWidth: widget.fromMyLearning ? null : 200,
            actions: [
              //* Change Language Button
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
                },
              ),
            ],
          ),

          //* Body scree Block
          body: Obx(() {
            return Stack(
              // shrinkWrap: false,
              children: [
                ListView(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.08, // 8%
                        vertical: size.height * 0.02, // 2%
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: context.isTablet ? MainAxisAlignment.start : MainAxisAlignment.center,
                        children: [
                          //* Image Block
                          Image.asset(
                            'assets/icons/logo_no_text_dark.png',
                            width: context.isTablet ? 240 : 150,
                            // height: context.isTablet ? 240 : 110,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: context.isTablet ? 20 : 10),

                          //* Title Block
                          Text(
                            'signin'.tr,
                            style: TextStyle(
                              fontSize: AppFontSize(context).titleSize,
                              fontFamily: AppFontStyle().fontMedium,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          SizedBox(height: 7),

                          //* Description Block
                          Text(
                            'signin_msg'.tr,
                            style: TextStyle(
                              fontSize: AppFontSize(context).normalTextSize,
                              fontFamily: AppFontStyle().fontRegular,
                              color: AppColor().secondaryText,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 40),

                          // Email & Phone Number TextField
                          TextField(
                            keyboardType: TextInputType.emailAddress,
                            controller: _controllerEmailPhone,
                            cursorColor: AppTheme().textTheme,
                            onChanged: (value) {
                              _controllerEmailPhone.text == value;
                              emailPhone.value = value;
                            },
                            autocorrect: false,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                                child: Icon(
                                  Icons.email,
                                  size: 24,
                                  color: AppColor().primaryColor,
                                ),
                              ),
                              //* Label in text field
                              label: RichText(
                                text: TextSpan(
                                  text: 'email_phone'.tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontRegular,
                                    color: AppColor().secondaryText,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: ' *',
                                      style: TextStyle(
                                        color: Colors.red, // Makes the asterisk red
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              labelStyle: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontRegular,
                                color: AppColor().secondaryText,
                              ),
                              // hintText: 'hint text',
                              // helperText: 'supporting text',
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                  borderSide: BorderSide(
                                    color: AppColor().secondaryText.withOpacity(0.5),
                                    width: 1.0,
                                  )),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                  borderSide: BorderSide(
                                    color: AppColor().secondaryText.withOpacity(0.5),
                                    width: 1.0,
                                  )),
                            ),
                            style: TextStyle(
                              fontSize: AppFontSize(context).normalTextSize,
                              fontFamily: AppFontStyle().fontRegular,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          SizedBox(height: 14),

                          //* password TextField
                          TextField(
                            controller: _controllerPassword,
                            cursorColor: AppTheme().textTheme,
                            obscureText: isSecure,
                            onChanged: (value) {
                              _controllerPassword.text == value;
                              password.value = value;
                            },
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: context.isTablet ? 16.0 : 14.0),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 20.0, right: 10.0),
                                child: Icon(
                                  Icons.lock,
                                  size: 24,
                                  color: AppColor().primaryColor,
                                ),
                              ),
                              // todo: Implement password reset flow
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
                                child: Icon(
                                  isSecure ? Icons.visibility_off : Icons.visibility,
                                  size: 24,
                                  color: AppColor().secondaryText,
                                ),
                              ),
                              //* Label in text field
                              label: RichText(
                                text: TextSpan(
                                  text: 'password'.tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontRegular,
                                    color: AppColor().secondaryText,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: ' *',
                                      style: TextStyle(
                                        color: Colors.red, // Makes the asterisk red
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              labelStyle: TextStyle(
                                fontSize: AppFontSize(context).normalTextSize,
                                fontFamily: AppFontStyle().fontRegular,
                                color: AppColor().secondaryText,
                              ),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                  borderSide: BorderSide(
                                    color: AppColor().secondaryText.withOpacity(0.5),
                                    width: 1.0,
                                  )),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                  borderSide: BorderSide(
                                    color: AppColor().secondaryText.withOpacity(0.5),
                                    width: 1.0,
                                  )),
                            ),
                            style: TextStyle(
                              fontSize: AppFontSize(context).normalTextSize,
                              fontFamily: AppFontStyle().fontRegular,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          SizedBox(height: 12),

                          // Forget Passwords
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // Forget Password Modal
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    constraints: BoxConstraints.loose(size),
                                    backgroundColor: AppTheme().cardTheme,
                                    builder: (BuildContext context) {
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                                        child: SingleChildScrollView(
                                          child: Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.only(left: 30, right: 30, bottom: 60, top: 12),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: <Widget>[
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width: 100,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        color: Colors.white,
                                                        border: Border.all(
                                                          color: AppColor().secondaryText,
                                                          width: 3.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 30),
                                                Text(
                                                  'reset_password'.tr,
                                                  style: TextStyle(
                                                    fontSize: AppFontSize(context).titleSize,
                                                    fontFamily: AppFontStyle().fontMedium,
                                                    color: AppTheme().textTheme,
                                                  ),
                                                ),
                                                SizedBox(height: 10),
                                                Text(
                                                  'reset_password_description'.tr,
                                                  style: TextStyle(
                                                    fontSize: AppFontSize(context).normalTextSize,
                                                    fontFamily: AppFontStyle().fontRegular,
                                                    color: AppColor().secondaryText,
                                                  ),
                                                ),
                                                SizedBox(height: 18),
                                                Obx(
                                                  () => TextField(
                                                    controller: _controllerEmailPhone,
                                                    keyboardType: TextInputType.emailAddress,
                                                    onChanged: (value) {
                                                      final input = value.trim();

                                                      if (input.isEmpty || input == '') {
                                                        isEmailSyntaxInvalid.value = false;
                                                      } else {
                                                        _controllerEmailPhone.text == input;
                                                        emailPhone.value = input;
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
                                                    maxLength: isPhoneNumber(_controllerEmailPhone.text) ? 10 : 255,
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
                                                      enabledBorder: textFieldBorder(context, isEmailSyntaxInvalid.value),
                                                      focusedBorder: textFieldBorder(context, isEmailSyntaxInvalid.value),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 18),
                                                Obx(() {
                                                  return SizedBox(
                                                    width: double.infinity,
                                                    child: ElevatedButton(
                                                      onPressed: (inputIcon.value == Icons.phone || inputIcon.value == Icons.email) && isEmailSyntaxInvalid.value == false && _controllerEmailPhone.text.isNotEmpty ? () => handleRequestOPT(context) : null,
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: AppColor().primaryColor,
                                                        padding: EdgeInsets.symmetric(horizontal: 50, vertical: context.isTablet ? 16 : 14),
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                                        shadowColor: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.5),
                                                      ),
                                                      child: Text(
                                                        "send_code".tr,
                                                        style: TextStyle(
                                                          fontSize: AppFontSize(context).normalTextSize,
                                                          color: AppColor().lightCard,
                                                          fontFamily: AppFontStyle().fontMedium,
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                })
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Text(
                                  'forget_pw'.tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontRegular,
                                    color: AppColor().primaryColor,
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 32),

                          //* Button Sign in
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: emailPhone.value.isEmpty || password.value.isEmpty ? null : () => handleLogin(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor().primaryColor,
                                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                shadowColor: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.5),
                                overlayColor: AppColor().lightCard,
                              ),
                              child: Text(
                                "signin".tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).descriptionLargeSize,
                                  color: AppColor().lightCard,
                                  fontFamily: AppFontStyle().fontMedium,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: context.isTablet ? 40 : 24),

                          //* Or Sign In with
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
                          //           'or_signin'.tr,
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
                          // SizedBox(height: context.isTablet ? 40 : 24),

                          //* Don't have any account block
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'dont_have_acc'.tr,
                                style: TextStyle(
                                  fontSize: AppFontSize(context).normalTextSize,
                                  fontFamily: AppFontStyle().fontRegular,
                                  color: AppColor().secondaryText,
                                ),
                              ),
                              SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => SignUpScreen(fromSignIn: true));
                                },
                                child: Text(
                                  'signup'.tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontRegular,
                                    color: AppColor().primaryColor,
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: context.isTablet ? 40 : 24),
                  ],
                ),
                if (_loginController.isLoading.value)
                  Positioned.fill(
                    // fill the entire screen
                    child: Container(
                      color: Colors.black.withOpacity(0.4),
                      child: Center(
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
                            backgroundColor: AppColor().secondaryText.withOpacity(0.2),
                            strokeCap: StrokeCap.round,
                            color: AppColor().primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                SizedBox(height: context.isTablet ? 40 : 24),
              ],
            );
          })),
    );
  }
}
