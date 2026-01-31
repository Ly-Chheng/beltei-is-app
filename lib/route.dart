import 'package:beltei_is_app/screens/account/parent/parent_dashboard.dart';
import 'package:beltei_is_app/screens/account/student/student_dashboard.dart';
import 'package:beltei_is_app/screens/account/teacher/teacher_dashboard.dart';
import 'package:beltei_is_app/screens/auth/signin_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_detail_screen.dart';
import 'package:beltei_is_app/screens/more/support_screen.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/screens/elearning/grade/grade_level_screen.dart';
import 'package:beltei_is_app/screens/more/about_us_screen.dart';
import 'package:beltei_is_app/screens/more/faqs_screen.dart';
import 'package:beltei_is_app/screens/more/how_to_use/how_to_use_screen.dart';
import 'package:beltei_is_app/screens/more/more_screen.dart';
import 'package:beltei_is_app/screens/auth/auth_screen.dart';
import 'package:beltei_is_app/screens/home/home_screen.dart';
import 'package:beltei_is_app/widgets/splash_screen_widget.dart';
import 'package:get/get.dart';

final appRoute = [
  GetPage(name: '/', page: () => const SplashScreen()),
  GetPage(name: '/home', page: () => const HomeScreen()),
  GetPage(name: '/course_by_category', page: () => const GradeLevelScreen(categoryId: 0, title: '')),

  // AUTH
  GetPage(name: '/auth', page: () => const AuthScreen()),
  GetPage(name: '/signin', page: () => const SigninScreen()),

  // ACCOUNT
  GetPage(name: '/student_dashboard', page: () => const StudentDashboard()),
  GetPage(name: '/parent_dashboard', page: () => const ParentDashboard()),
  GetPage(name: '/teacher_dashboard', page: () => const TeacherDashboard()),

  // MORE
  GetPage(name: '/more', page: () => const MoreScreen()),
  GetPage(name: '/about_us', page: () => AboutUsScreen()),
  GetPage(name: '/faqs', page: () => FAQsScreen()),
  GetPage(name: '/how_to_use', page: () => HowToUseScreen()),
  GetPage(name: '/term_condition', page: () => TermsAndPrivacyScreen(type: '')),
  GetPage(name: '/support', page: () => SupportScreen()),

  // menus
  GetPage(name: "/news_detail", page: () => NewDetailScreen(newsId: Get.arguments['newsId'], language: Get.arguments['language'], pdfFile: Get.arguments['pdfFile'])),
];
