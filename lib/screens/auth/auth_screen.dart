import 'package:beltei_is_app/controllers/bottomNavigationBar/navigationbar.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final controller = Get.put(BottomNavigationBarController());
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // បិទការ Back បែបធម្មតា
      onPopInvokedWithResult: (didPop, result) {
        controller.selectedIndex.value = 0;
      },
      child: Scaffold(
        body: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  return Column(
                    children: [
                      _buildHeaderSection(constraints),
                      _rolesSection(constraints, context),
                    ],
                  );
                },
              ),
              _buildHeaderIcons(controller, context),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildHeaderSection(BoxConstraints constraints) {
  return Stack(
    alignment: Alignment.center,
    children: [
      SizedBox(
        height: constraints.maxHeight * 0.58,
        child: Image.asset(
          'assets/images/auth/bg_wave.png',
          width: double.infinity,
          fit: BoxFit.fill,
        ),
      ),
      Image.asset(
        'assets/images/auth/logo&name.png',
        width: 260,
        fit: BoxFit.fill,
      ),
    ],
  );
}

Widget _rolesSection(BoxConstraints constraints, BuildContext context) {
  return SizedBox(
      height: constraints.maxHeight * 0.42,
      child: Column(
        children: [
          const SizedBox(height: 10),
          buildTextLabel(context, 'welcome'.tr),
          const SizedBox(height: 6),
          buildTextLabel(context, 'select_account'.tr, isWelcome: false),
          const SizedBox(height: 16),
          ...rolesAccount.map((roleAccount) {
            return _buildRolesAccountButton(context, roleAccount);
          })
        ],
      ));
}

Widget _buildRolesAccountButton(BuildContext context, Map<String, dynamic> roleAccount) {
  final accountId = roleAccount['account'] as int;
  final roleIcon = roleAccount['image'] as String;
  final roleLabel = roleAccount['label'] as String;
  final roleRouteName = roleAccount['routeName'] as String;

  return CupertinoButton(
    onPressed: () => Get.toNamed(
      '/$roleRouteName',
      arguments: {
        'roleLabel': roleLabel,
        'roleIcon': roleIcon,
        'accountId': accountId,
      },
    ),
    padding: EdgeInsets.zero,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.09, vertical: 7),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: AppColor().hoverPrimaryColor,
      ),
      child: Container(
        margin: EdgeInsets.only(left: 40),
        width: 160,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(roleIcon, width: 26, height: 26),
            const SizedBox(width: 10),
            Text(
              roleLabel.tr,
              style: TextStyle(
                fontFamily: AppFontStyle().fontMedium,
                fontSize: AppFontSize(context).normalTextSize,
                color: AppColor().lightCard,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildTextLabel(BuildContext context, String labelText, {bool isWelcome = true}) {
  return Text(
    labelText,
    style: TextStyle(
      fontFamily: isWelcome ? AppFontStyle().fontMedium : AppFontStyle().fontRegular,
      fontSize: isWelcome ? AppFontSize(context).titleSize : AppFontSize(context).normalTextSize,
      color: isWelcome ? AppColor().hoverPrimaryColor : AppColor().secondaryText,
    ),
    textAlign: TextAlign.center,
  );
}

Widget _buildHeaderIcons(BottomNavigationBarController controller, BuildContext context) {
  return Positioned(
    top: MediaQuery.of(Get.context!).padding.top,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05),
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          iconButton(Icons.arrow_back, () => controller.selectedIndex.value = 0),
          iconButton(Icons.people_rounded, () => controller.selectedIndex.value = 2),
        ],
      ),
    ),
  );
}

Widget iconButton(IconData icon, Function() onPressed) {
  return CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: onPressed,
    child: Container(
      width: 50,
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.black26.withOpacity(.2),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Icon(icon, color: Colors.white, size: 26),
    ),
  );
}

List<Map<String, dynamic>> rolesAccount = [
  {
    "id": 1,
    "routeName": 'signin',
    "image": "assets/images/auth/student.png",
    "label": 'student',
    "account": 0,
  },
  {
    "id": 2,
    "routeName": 'signin',
    "image": "assets/images/auth/parent.png",
    "label": 'parent',
    "account": 1,
  },
  {
    "id": 3,
    "routeName": 'signin',
    "image": "assets/images/auth/teacher.png",
    "label": 'teacher',
    "account": 2,
  },
];
