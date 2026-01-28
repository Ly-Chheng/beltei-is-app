import 'package:beltei_is_app/screens/auth/verify_otp_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_detail_screen.dart';
import 'package:beltei_is_app/screens/more/change_password_screen.dart';
import 'package:beltei_is_app/screens/more/support_screen.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/screens/auth/sign_up_screen.dart';
import 'package:beltei_is_app/screens/elearning/grade/grade_level_screen.dart';
import 'package:beltei_is_app/screens/more/about_us_screen.dart';
import 'package:beltei_is_app/screens/more/faqs_screen.dart';
import 'package:beltei_is_app/screens/more/how_to_use/how_to_use_screen.dart';
import 'package:beltei_is_app/screens/more/update_profile_screen.dart';
import 'package:beltei_is_app/screens/more/more_screen.dart';
import 'package:beltei_is_app/screens/my_learning/my_course/my_course_screen.dart';
import 'package:beltei_is_app/screens/my_learning/my_learning_screen.dart';
import 'package:beltei_is_app/screens/my_learning/todo/categories_todo_screen.dart';
import 'package:beltei_is_app/screens/my_learning/todo/todolist_screen.dart';
import 'package:beltei_is_app/screens/my_learning/purchase_history/purchase_history_screen.dart';
import 'package:beltei_is_app/screens/onboarding/on_boarding_screen.dart';
import 'package:beltei_is_app/screens/home/home_screen.dart';
import 'package:beltei_is_app/widgets/splash_screen_widget.dart';
import 'package:get/get.dart';

final appRoute = [
  GetPage(name: '/', page: () => const SplashScreen()),

  // Onboarding
  GetPage(name: '/onboarding', page: () => const OnBoardingScreen()),
  GetPage(name: '/signIn', page: () => const SignInScreen(fromMyLearning: false)),
  GetPage(name: '/signUp', page: () => const SignUpScreen(fromSignIn: false)),
  GetPage(name: '/verifyOtp', page: () => const VerifyOPTScreen(emailPhone: '')),

  // Home Screen
  GetPage(name: '/home', page: () => const HomeScreen()),
  GetPage(name: '/course_by_category', page: () => const GradeLevelScreen(categoryId: 0, title: '')),

  // My Learning Screen
  GetPage(name: '/mylearning', page: () => const MyLearningScreen()),
  GetPage(name: '/my_course', page: () => const MyCourseScreen(tabIndex: 0)),
  GetPage(name: '/purchased', page: () => const PurchasedScreen()),
  GetPage(name: '/todolist', page: () => const TodoListScreen()),
  GetPage(name: '/categories_todo', page: () => const CategoriesTodoScreen()),

  // More Screen
  GetPage(name: '/more', page: () => const MoreScreen()),
  GetPage(name: '/update_profile', page: () => UpdateProfileScreen()),
  GetPage(name: '/about_us', page: () => AboutUsScreen()),
  GetPage(name: '/faqs', page: () => FAQsScreen()),
  GetPage(name: '/how_to_use', page: () => HowToUseScreen()),
  GetPage(name: '/term_condition', page: () => TermsAndPrivacyScreen(type: '')),
  GetPage(name: '/support', page: () => SupportScreen()),
  GetPage(name: '/change_password', page: () => ChangePasswordScreen()),

  // menus
  GetPage(name: "/news_detail", page: () => NewDetailScreen(newsId: Get.arguments['newsId'], language: Get.arguments['language'], pdfFile: Get.arguments['pdfFile'])),
];
