import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/screens/auth/auth_screen.dart';
import 'package:beltei_is_app/services/notification_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/device_info.dart';
import 'package:beltei_is_app/widgets/custom_text_button.dart';
import 'package:beltei_is_app/widgets/custom_text_input.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninScreen extends StatefulWidget {
  final String roleLabel;
  final String roleIcon;
  final int accountId;

  const SigninScreen({
    super.key,
    required this.roleLabel,
    required this.roleIcon,
    required this.accountId,
  });

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final auth = Get.find<AuthController>();
  final studentIdController = TextEditingController();
  final passwordController = TextEditingController();

  RxString fcmToken = ''.obs;
  RxBool isSecure = true.obs;
  RxBool isTapped = false.obs;

  @override
  void initState() {
    super.initState();

    _initDeviceInfo();
    _initFcmToken();

    studentIdController.addListener(() => setState(() {}));
    passwordController.addListener(() => setState(() {}));
  }

  Future<void> _initDeviceInfo() async {
    final device = await DeviceInfo.getInfo();
    auth.deviceId.value = device.deviceId ?? '';
  }

  Future<void> _initFcmToken() async {
    await FirebaseNotificationService().initNotification();
    fcmToken.value = GlobalConfig.fcmToken ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            _buildBackground(context),
            Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.09),
                child: Obx(() {
                  return ListView(
                    children: [
                      SizedBox(height: MediaQuery.of(context).size.height * 0.25),
                      Image.asset(widget.roleIcon, width: 80, height: 80),
                      const SizedBox(height: 20),

                      buildTextLabel(context, widget.roleLabel.tr),
                      const SizedBox(height: 5),

                      buildTextLabel(context, 'login_label'.tr, isWelcome: false),
                      const SizedBox(height: 30),

                      // Student ID
                      CustomTextInput(
                        controller: studentIdController,
                        label: 'student_id'.tr,
                        prefixIcon: Icons.person_2_rounded,
                        prefixIconColor: AppColor().hoverPrimaryColor,
                        filled: true,
                      ),
                      const SizedBox(height: 12),

                      CustomTextInput(
                        controller: passwordController,
                        label: 'password'.tr,
                        prefixIcon: Icons.lock_person,
                        obscureText: isSecure.value,
                        suffixIcon: isSecure.value ? Icons.visibility_off : Icons.visibility,
                        suffixOnPressed: () => isSecure.value = !isSecure.value,
                        prefixIconColor: AppColor().hoverPrimaryColor,
                        filled: true,
                      ),
                      const SizedBox(height: 30),

                      customTextButton(
                        context: context,
                        title: 'signin'.tr,
                        titleColor: Colors.white,
                        backgroundColor: AppColor().hoverPrimaryColor,
                        icon: Icons.arrow_forward_rounded,
                        isIconAfterLabel: true,
                        onPressed: (studentIdController.text.isEmpty || passwordController.text.isEmpty)
                            ? null
                            : () async {
                                if (isTapped.value) return;
                                isTapped.value = true;
                                await auth.handleSignin(
                                  context,
                                  studentIdController.text,
                                  passwordController.text,
                                  auth.deviceId.value,
                                  widget.accountId,
                                  fcmToken.value,
                                );

                                isTapped.value = false;
                              },
                      ),
                    ],
                  );
                })),
            Positioned(
              left: MediaQuery.of(context).size.width * 0.05,
              top: MediaQuery.of(Get.context!).padding.top,
              child: iconButton(Icons.arrow_back, () => Get.back()),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildBackground(BuildContext context) {
  return ShaderMask(
    shaderCallback: (rect) {
      return const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.black38, Colors.transparent],
        stops: [0.1, 1.0],
      ).createShader(rect);
    },
    blendMode: BlendMode.dstIn,
    child: Image.asset(
      'assets/images/auth/bg_b22.png',
      width: double.infinity,
      height: 420,
      fit: BoxFit.cover,
    ),
  );
}
