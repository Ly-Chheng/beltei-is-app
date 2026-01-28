import 'dart:async';
import 'package:beltei_is_app/controllers/auth/request_otp_controller.dart';
import 'package:beltei_is_app/controllers/auth/verify_otp_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/screens/auth/create_new_password_screen.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:beltei_is_app/widgets/language_icon_view_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class VerifyOPTScreen extends StatefulWidget {
  final String emailPhone;
  final String emailPhoneType;
  final String deviceId;
  final String deviceName;
  final String platform;
  final String deviceVersion;

  const VerifyOPTScreen({
    super.key,
    required this.emailPhone,
    this.emailPhoneType = '',
    this.deviceId = '',
    this.deviceName = '',
    this.platform = '',
    this.deviceVersion = '',
  });

  @override
  State<VerifyOPTScreen> createState() => _VerifyOPTScreenState();
}

class _VerifyOPTScreenState extends State<VerifyOPTScreen> {
  String newDigit = '';
  final TextEditingController _otpController = TextEditingController();
  final _verifyOtpController = Get.put(VerifyOtpController());
  final _requestOptController = Get.put(RequestOptController());

  RxBool canResend = false.obs;
  int _seconds = 120;
  Timer? _timer;
  // FUNCTION HANDLE TIMER
  void startTimer() {
    _seconds = 120;
    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
          canResend.value = false;
        } else {
          _timer?.cancel(); // Stop the timer when done
          canResend.value = true;
        }
      });
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // HANDLE ON VERIFY OTP COMPLETED
  Future<void> handleVerifyOTP(BuildContext context) async {
    int digitCode = int.parse(_otpController.text);
    showLoadingDialog();
    await Future.delayed(Duration(seconds: 1));
    await _verifyOtpController.verifyOTPcode(widget.emailPhone, digitCode, widget.emailPhoneType);
    Get.back();
    if (_verifyOtpController.verifyOTP.value.code == 200) {
      final emailPhone = _verifyOtpController.verifyOTP.value.data!.email ?? _verifyOtpController.verifyOTP.value.data!.phoneNumber;
      final resetToken = _verifyOtpController.verifyOTP.value.data!.resetToken;
      Get.off(() => CreateNewPasswordScreen(
            emailPhone: emailPhone!,
            emailPhoneType: widget.emailPhoneType,
            resetToken: resetToken ?? '',
          ));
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
          _verifyOtpController.verifyOTP.value.message ?? 'somethingWrong'.tr,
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

  // FUNCTION HANDLE RESEND OTP
  Future<void> handleResendOTP(BuildContext context) async {
    showLoadingDialog();
    await Future.delayed(const Duration(seconds: 1));

    await _requestOptController.getOTPrequest(
      widget.emailPhone,
      widget.emailPhoneType,
      widget.deviceId,
      widget.deviceName,
      widget.platform,
      widget.deviceVersion,
    );
    Get.back();
    if (_requestOptController.requestOPT.value.code == 200) {
      startTimer();
    } else {
      canResend.value == false;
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

  @override
  Widget build(BuildContext context) {
    String displayTime = "${(_seconds ~/ 60).toString().padLeft(1, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}";
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        //* App Bar Block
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

        //* Body Block
        body: SingleChildScrollView(
          // physics: const NeverScrollableScrollPhysics(), // Disable scrolling
          // keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * (context.isTablet ? 0.1 : 0.08),
            vertical: MediaQuery.of(context).size.width * (context.isTablet ? 0.1 : 0.05),
          ),
          child: SizedBox(
            width: double.infinity,
            // height: MediaQuery.of(context).size.height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //* Logo
                Image.asset(
                  'assets/images/auth/verifyOTP.png',
                  width: context.isTablet ? 300 : 280,
                  height: context.isTablet ? 300 : 280,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: context.isTablet ? 300 : 280,
                      height: context.isTablet ? 300 : 280,
                      color: Colors.grey[300],
                      child: Icon(Icons.broken_image, color: Colors.grey),
                    );
                  },
                ),
                SizedBox(height: context.isTablet ? 20 : 10),
                //* Title
                //* Title
                Text(
                  'verify_code'.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).titleSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppTheme().textTheme,
                  ),
                ),
                SizedBox(height: 8),
                //* Description Block
                RichText(
                  text: TextSpan(
                    text: widget.emailPhoneType == 'email' ? 'verify_code_email_msg'.tr : 'verify_code_phone_msg'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: AppColor().secondaryText,
                      height: 1.7,
                    ),
                    children: [
                      TextSpan(
                        text: ' ${widget.emailPhone}',
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontMedium,
                          color: AppColor().primaryColor,
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),
                //* Pinput Widget for OTP
                Pinput(
                  length: 4,
                  autofocus: true,
                  controller: _otpController,
                  defaultPinTheme: PinTheme(
                    width: context.isTablet ? 70 : 50,
                    height: context.isTablet ? 70 : 50,
                    textStyle: TextStyle(
                      fontSize: AppFontSize(context).titleSize,
                      fontWeight: FontWeight.bold,
                      color: AppColor().primaryColor,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor().primaryColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColor().primaryColor.withOpacity(0.2),
                      ),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    width: context.isTablet ? 70 : 50,
                    height: context.isTablet ? 70 : 50,
                    textStyle: TextStyle(
                      fontSize: AppFontSize(context).titleSize,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor().primaryColor.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColor().primaryColor.withOpacity(0.2),
                      ),
                    ),
                  ),
                  onCompleted: (pin) => handleVerifyOTP(context),
                ),
                SizedBox(height: 40),
                //* Countdown timer
                Text(
                  displayTime,
                  style: TextStyle(
                    fontSize: AppFontSize(context).descriptionLargeSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().primaryColor,
                  ),
                ),
                SizedBox(height: 20),
                //* Resend message
                Text(
                  'verify_code_resend_msg'.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontRegular,
                    color: AppColor().secondaryText,
                  ),
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: _seconds == 0 ? () => handleResendOTP(context) : null,
                  // onTap: () {
                  // Get.to(const CreateNewPasswordScreen());
                  // },
                  child: Text(
                    'verify_code_resend'.tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      fontFamily: AppFontStyle().fontRegular,
                      color: _seconds == 0 ? AppColor().primaryColor : AppColor().secondaryText,
                    ),
                  ),
                ),
                SizedBox(height: context.isTablet ? 70 : 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
