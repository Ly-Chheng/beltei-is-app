import 'package:beltei_is_app/controllers/auth/create_new_pw_controller.dart';
import 'package:beltei_is_app/widgets/language_icon_view_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/utils/change_language.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  final String emailPhoneType;
  final String emailPhone;
  final String resetToken;
  const CreateNewPasswordScreen({super.key, required this.emailPhone, required this.emailPhoneType, required this.resetToken});

  @override
  State<CreateNewPasswordScreen> createState() => _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  bool isSecure = true;
  bool isConfirmSecure = true;
  final TextEditingController _controllerNewPassword = TextEditingController();
  final TextEditingController _controllerConfirmNewPassword = TextEditingController();
  final CreateNewPwController _createNewPwController = Get.put(CreateNewPwController());

  Future<void> handleCreateNewPassword(BuildContext context) async {
    showLoadingDialog();
    await Future.delayed(Duration(seconds: 1));
    await _createNewPwController.createNewPasswords(
      widget.emailPhoneType,
      widget.emailPhone,
      _controllerNewPassword.text,
      _controllerConfirmNewPassword.text,
      widget.resetToken,
    );
    Get.back();

    if (_createNewPwController.createNewPassword.value.code == 200) {
      Get.back();
      Get.back();
      Get.back();
      Get.snackbar(
        '',
        '',
        duration: Duration(seconds: 3),
        animationDuration: Duration(milliseconds: 300),
        forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
        reverseAnimationCurve: Curves.fastLinearToSlowEaseIn,
        titleText: Text(
          'success'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).descriptionLargeSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
        ),
        messageText: Text(
          _createNewPwController.createNewPassword.value.message ?? '',
          style: TextStyle(
            fontSize: AppFontSize(context).normalTextSize,
            fontFamily: AppFontStyle().fontRegular,
            color: AppColor().lightCard,
          ),
        ),
        backgroundColor: AppColor().successColor.withOpacity(0.8),
        colorText: Colors.white,
      );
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
          _createNewPwController.createNewPassword.value.message ?? 'somethingWrong'.tr,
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
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      //* App Bar Block
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        forceMaterialTransparency: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
            Get.back();
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: AppTheme().textTheme),
        ),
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
              }),
        ],
      ),

      //* Body block
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * (context.isTablet ? 0.1 : 0.08),
          ),
          child: Column(
            children: [
              //* Logo
              Image.asset(
                'assets/images/auth/verifyOTP.png',
                width: context.isTablet ? 300 : 230,
                height: context.isTablet ? 300 : 230,
              ),
              SizedBox(height: 10),
              //* Title
              Text(
                'create_new_password'.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).titleSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppTheme().textTheme,
                ),
              ),
              SizedBox(height: 8),
              //* Description Block
              Text(
                'create_new_password_label'.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontRegular,
                  color: AppColor().secondaryText,
                  height: Get.locale == const Locale('km', 'KM') ? 1.7 : null,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              //* password TextField
              TextField(
                cursorColor: AppTheme().textTheme,
                obscureText: isSecure,
                controller: _controllerNewPassword,
                onChanged: (value) {
                  _controllerNewPassword.text = value;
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
                        borderRadius: BorderRadius.circular(100.0),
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
                      color: AppColor().secondaryText.withOpacity(.8),
                    ),
                  ),
                  //! Label in text field
                  label: RichText(
                    text: TextSpan(
                      text: 'new_password'.tr,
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
                        color: AppColor().secondaryText.withOpacity(.5),
                        width: 1.0,
                      )),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: BorderSide(
                        color: AppColor().secondaryText.withOpacity(.5),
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
              //* password TextField
              TextField(
                cursorColor: AppTheme().textTheme,
                obscureText: isConfirmSecure,
                controller: _controllerConfirmNewPassword,
                onChanged: (value) {
                  // todo: Implement input validation and update the state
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
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        isConfirmSecure = !isConfirmSecure;
                      });
                    },
                    child: Icon(
                      isConfirmSecure ? Icons.visibility_off : Icons.visibility,
                      size: 24,
                      color: AppColor().secondaryText.withOpacity(.8),
                    ),
                  ),
                  //! Label in text field
                  label: RichText(
                    text: TextSpan(
                      text: 'confirm_new_password'.tr,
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
                        color: AppColor().secondaryText.withOpacity(.5),
                        width: 1.0,
                      )),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: BorderSide(
                        color: AppColor().secondaryText.withOpacity(.5),
                        width: 1.0,
                      )),
                ),
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  fontFamily: AppFontStyle().fontRegular,
                  color: AppTheme().textTheme,
                ),
              ),
              SizedBox(height: 40),

              //* Button Change Password
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    handleCreateNewPassword(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor().primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    shadowColor: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.5),
                  ),
                  child: Text(
                    "create_new_password".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                      fontFamily: AppFontStyle().fontMedium,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
