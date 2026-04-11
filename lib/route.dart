import 'package:beltei_is_app/screens/accounts/parent/parent_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/student/attendance/student_attendance_report_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/attendance/student_attendance_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/class_schedule/student_class_schedule_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/dashboard/student_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/student/payment/student_payment_history_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/payment/student_payment_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/profile/student_profile_screen.dart';
import 'package:beltei_is_app/screens/accounts/teacher/teacher_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/widget/classroom_widget.dart';
import 'package:beltei_is_app/screens/auth/signin_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_detail_screen.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/screens/menus/elearning/grade/grade_level_screen.dart';
import 'package:beltei_is_app/screens/more/about/about_us_screen.dart';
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
  GetPage(name: '/course_by_category', page: () => const GradeLevelScreen(programId: 0, title: '')),

  // AUTH
  GetPage(name: '/auth', page: () => const AuthScreen()),
  GetPage(name: '/signin', page: () => const SigninScreen(roleLabel: '', roleIcon: '', accountId: 0)),

  // ACCOUNT
  GetPage(name: '/student/dashboard', page: () => const StudentDashboard()),
  GetPage(name: '/parent/dashboard', page: () => const ParentDashboard()),
  GetPage(name: '/teacher/dashboard', page: () => const TeacherDashboard()),

  // STUDENT
  GetPage(name: '/student/profile', page: () => StudentProfileScreen()),
  GetPage(name: '/student/payment', page: () => StudentPaymentScreen()),
  GetPage(name: '/student/payment/history', page: () => StudentPaymentHistoryScreen()),
  GetPage(name: '/student/attendance', page: () => StudentAttendanceScreen()),
  GetPage(name: '/student/attendance/report', page: () => StudentAttendanceReportScreen()),
  GetPage(name: '/student/classsroom', page: () => ClassroomScreen()),
  GetPage(name: '/student/classsroom/class_schedule', page: () => StudentClassScheduleScreen()),

  // MORE
  GetPage(name: '/more', page: () => const MoreScreen()),
  GetPage(name: '/about_us', page: () => AboutUsScreen()),
  GetPage(name: '/faqs', page: () => FAQsScreen()),
  GetPage(name: '/how_to_use', page: () => HowToUseScreen()),
  GetPage(name: '/term_condition', page: () => TermsAndPrivacyScreen()),

  // menus
  GetPage(name: "/news_detail", page: () => NewDetailScreen(newsId: Get.arguments['newsId'], language: Get.arguments['language'], pdfFile: Get.arguments['pdfFile'])),
];
