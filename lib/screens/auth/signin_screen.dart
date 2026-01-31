import 'package:beltei_is_app/controllers/auth/signin_controller.dart';
import 'package:beltei_is_app/screens/auth/auth_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_text_button.dart';
import 'package:beltei_is_app/widgets/custom_text_input.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final signinCon = Get.put(SigninController());

  final studentIdController = TextEditingController();
  final passwordController = TextEditingController();
  RxBool isSecure = true.obs;

  @override
  Widget build(BuildContext context) {
    final dynamic args = Get.arguments;
    final String roleLabel = args['roleLabel'] ?? "Student";
    final String roleIcon = args['roleIcon'] ?? "";
    final int accountId = args['accountId'] ?? "";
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
                      Image.asset(roleIcon, width: 80, height: 80),
                      const SizedBox(height: 20),

                      buildTextLabel(context, roleLabel.tr),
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
                        suffixIcon: isSecure.value ? Icons.visibility : Icons.visibility_off,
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
                        onPressed: () => signinCon.handleSignin(studentIdController.text, passwordController.text, accountId),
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
