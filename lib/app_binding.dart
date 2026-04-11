import 'package:beltei_is_app/controllers/auth/auth_controller.dart';
import 'package:beltei_is_app/controllers/bottomTap/bottom_navigation_controller.dart';
import 'package:beltei_is_app/controllers/elearning/gradeLevel/grade_level_controller.dart';
import 'package:beltei_is_app/controllers/elearning/program/main_program_controller.dart';
import 'package:beltei_is_app/controllers/elearning/subject/subject_controller.dart';
import 'package:beltei_is_app/controllers/menus/admission/admission_controller.dart';
import 'package:beltei_is_app/controllers/menus/contacts/contact_controller.dart';
import 'package:beltei_is_app/controllers/menus/facebook_pages/facebook_pages_controller.dart';
import 'package:beltei_is_app/controllers/menus/campuses/campus_controller.dart';
import 'package:beltei_is_app/controllers/menus/job_opportunity/job_opportunitiy_controller.dart';
import 'package:beltei_is_app/controllers/menus/school_program/school_program_controller.dart';
import 'package:beltei_is_app/controllers/menus/news/news_controller.dart';
import 'package:beltei_is_app/controllers/menus/tuition_fees/tuition_fees_controller.dart';
import 'package:beltei_is_app/controllers/more/about_us_controller.dart';
import 'package:beltei_is_app/controllers/more/faqs_controller.dart';
import 'package:beltei_is_app/controllers/more/how_to_use_controller.dart';
import 'package:beltei_is_app/controllers/more/terms_condition_controller.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // MENUS
    Get.put(NewsController(), permanent: true);
    Get.put(SchoolProgramController(), permanent: true);
    Get.put(AdmissionController(), permanent: true);
    Get.put(TuitionFeesController(), permanent: true);
    Get.put(CampusController(), permanent: true);
    Get.put(ContactController(), permanent: true);
    Get.put(FacebookPagesController(), permanent: true);
    Get.put(JobOpportunitiyController(), permanent: true);

    // E-LEARNING
    Get.put(MainProgramController(), permanent: true);
    Get.put(GradeLevelController(), permanent: true);
    Get.put(SubjectController(), permanent: true);

    // MORE
    Get.put(AboutUsController(), permanent: true);
    Get.put(TermsConditionController(), permanent: true);
    Get.put(HowToUseController(), permanent: true);
    Get.put(FaqsController(), permanent: true);

    // AUTH

    Get.put(AuthController(), permanent: true);
    Get.put(BottomNavigationBarController());
  }
}
