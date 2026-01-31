import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:beltei_is_app/screens/bottomTab/bottom_navigation_bar.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final languageCode = Get.locale!.languageCode;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Theme.of(context).cardColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/splash_logo.png',
              fit: BoxFit.cover,
              height: 260,
            ),
            const SizedBox(height: 5),
            _buildTextAnimation(getLocalLang(languageCode), languageCode),
          ],
        ),
      ),
    );
  }
}

/// -------------------
/// GET LOCALE LANGUAGE
/// -------------------
String getLocalLang(String langCode) {
  switch (langCode) {
    case 'en':
      return 'Quality, Efficiency, Excellence, Morality, Virtue';
    case 'cn':
      return '品质、效率、卓越、道德、美德';
    case 'km':
      return 'គុណភាព ប្រសិទ្ធភាព ឧត្តមភាព សីលធម៌ គុណធម៌';
    default:
      return 'គុណភាព ប្រសិទ្ធភាព ឧត្តមភាព សីលធម៌ គុណធម៌';
  }
}

/// -------------------
/// GET LOCALE LANGUAGE
/// -------------------
String getSlogan(String langCode) {
  switch (langCode) {
    case 'en':
      return 'BELTEI, The Best Quality of Education in Cambodia!';
    case 'cn':
      return '贝蒂，柬埔寨最佳教育品质！';
    case 'km':
      return 'BELTEI, The Best Quality of Education in Cambodia!';
    default:
      return 'BELTEI, The Best Quality of Education in Cambodia!';
  }
}

/// -------------------
/// GET Splash screen font style
/// -------------------
TextStyle getFontStyle(String langCode) {
  switch (langCode) {
    case 'en':
      return TextStyle(fontSize: 12.0, fontFamily: AppFonts().fontEngBold, color: Color(0xFFD19C14));
    case 'cn':
      return TextStyle(fontSize: 12.0, fontFamily: AppFonts().fontChiBold, color: Color(0xFFD19C14));
    case 'km':
      return TextStyle(fontSize: 14.0, fontFamily: AppFonts().fontKhBold, color: Color(0xFFD19C14));
    default:
      return TextStyle(fontSize: 14.0, fontFamily: AppFonts().fontKhBold, color: Color(0xFFD19C14));
  }
}

/// -------------------
/// GET Slogan font style
/// -------------------
TextStyle getSloganFontStyle(String langCode, BuildContext context) {
  double fontSize = context.isTablet ? 14.0 : 12.0;
  switch (langCode) {
    case 'en':
      return TextStyle(fontSize: fontSize, fontFamily: AppFonts().fontEngBold, color: Colors.white);
    case 'cn':
      return TextStyle(fontSize: fontSize, fontFamily: AppFonts().fontChiBold, color: Colors.white);
    case 'km':
      return TextStyle(fontSize: fontSize, fontFamily: AppFonts().fontKhBold, color: Colors.white);
    default:
      return TextStyle(fontSize: fontSize, fontFamily: AppFonts().fontKhBold, color: Colors.white);
  }
}

/// ------------------------
/// TEXT ANIMATION SECTION
/// ------------------------
Widget _buildTextAnimation(String text, String langCode) {
  return SizedBox(
    width: double.infinity,
    child: DefaultTextStyle(
      style: getFontStyle(langCode),
      child: AnimatedTextKit(
        animatedTexts: [
          TyperAnimatedText(
            text,
            textAlign: TextAlign.center,
            speed: Duration(milliseconds: 80),
          ),
        ],
        totalRepeatCount: 1,
        onFinished: () => Get.off(() => const BottomNavigationBarScreen()),
      ),
    ),
  );
}
