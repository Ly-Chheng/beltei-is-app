import 'package:beltei_is_app/screens/accounts/others/children_screen.dart';
import 'package:beltei_is_app/screens/accounts/others/school_calendar_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/attendance/parent_attendance_report_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/attendance/parent_attendance_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/class_schedule/parent_class_schedule_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/dashboard/parent_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/parent/e_wallet/e_wallet_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/exam_schedule/parent_exam_schedule_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/feedback/parent_feedback_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/homework/parent_homework_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/payment/parent_payment_history_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/payment/parent_payment_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/profile/family_profile_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/resource/parent_resource_screen.dart';
import 'package:beltei_is_app/screens/accounts/setting/change_pin_screen.dart';
import 'package:beltei_is_app/screens/accounts/setting/student_setting_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/achievement/student_achievement_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/attendance/student_attendance_report_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/attendance/student_attendance_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/classSchedule/student_class_schedule_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/courses/student_course_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/dashboard/student_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/student/eWallet/student_wallet_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/examSchedule/student_exam_schedule_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/homework/student_homework_detail_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/homework/student_homework_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/payment/student_payment_history_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/payment/student_payment_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/profile/student_profile_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/studyResult/student_study_result_detail_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/studyResult/student_study_result_screen.dart';
import 'package:beltei_is_app/screens/accounts/student/todo/student_todo_screen.dart';
import 'package:beltei_is_app/screens/accounts/teacher/teacher_dashboard.dart';
import 'package:beltei_is_app/screens/accounts/others/children_class_screen.dart';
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
  GetPage(name: '/student/wallet', page: () => StudentWalletScreen()),
  GetPage(name: '/student/achievement', page: () => StudentAchievementScreen()),
  GetPage(name: '/student/attendance', page: () => StudentAttendanceScreen()),
  GetPage(name: '/student/attendance/report', page: () => StudentAttendanceReportScreen()),
  GetPage(name: '/student/classsroom', page: () => ClassroomScreen()),
  GetPage(name: '/student/classsroom/class_schedule', page: () => StudentClassScheduleScreen()),
  GetPage(name: '/student/classsroom/exam_schedule', page: () => StudentExamScheduleScreen()),
  GetPage(name: '/student/classsroom/homework', page: () => StudentHomeworkScreen()),
  GetPage(name: '/student/classsroom/homework/detail', page: () => StudentHomeworkDetailScreen()),
  GetPage(name: '/student/classsroom/study_result', page: () => StudentStudyResultScreen()),
  GetPage(name: '/student/classsroom/study_result/detail', page: () => StudentStudyResultDetailScreen()),
  GetPage(name: '/student/todo', page: () => StudentTodoScreen()),
  GetPage(name: '/schoolcalendar', page: () => SchoolCalendarScreen()),
  GetPage(name: '/student/course', page: () => StudentCourseScreen()),
  GetPage(name: '/student/setting', page: () => StudentSettingScreen()),

  // PARENT
  GetPage(name: '/parent/profile', page: () => ParentProfileScreen()),
  GetPage(name: '/parent/payment', page: () => ParentPaymentScreen()),
  GetPage(name: '/parent/payment/history', page: () => ParentPaymentHistoryScreen()),
  GetPage(name: '/parent/children', page: () => ChildrenScreen()),
  GetPage(name: '/parent/attendance', page: () => ParentAttendanceScreen()),
  GetPage(name: '/parent/attendance/report', page: () => ParentAttendanceReportScreen()),
  GetPage(name: '/parent/homework', page: () => ParentHomeworkScreen()),
  GetPage(name: '/parent/class_schedule', page: () => ParentClassScheduleScreen()),
  GetPage(name: '/parent/exam_schedule', page: () => ParentExamScheduleScreen()),
  GetPage(name: '/parent/resource', page: () => ParentResourseScreen()),
  GetPage(name: '/parent/feedback', page: () => ParentFeedbackScreen()),
  GetPage(name: '/parent/setting/e_wallet', page: () => EWalletScreen()),
  GetPage(name: '/parent/setting/change_pin', page: () => CreateWalletPinScreen()),

  // MORE
  GetPage(name: '/more', page: () => const MoreScreen()),
  GetPage(name: '/about_us', page: () => AboutUsScreen()),
  GetPage(name: '/faqs', page: () => FAQsScreen()),
  GetPage(name: '/how_to_use', page: () => HowToUseScreen()),
  GetPage(name: '/term_condition', page: () => TermsAndPrivacyScreen()),

  // menus
  GetPage(name: "/news_detail", page: () => NewDetailScreen(newsId: Get.arguments['newsId'], language: Get.arguments['language'], pdfFile: Get.arguments['pdfFile'])),
];
