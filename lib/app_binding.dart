import 'package:beltei_is_app/controllers/home/main_program_controller.dart';
import 'package:beltei_is_app/controllers/menus/contacts/contact_controller.dart';
import 'package:beltei_is_app/controllers/menus/facebook_pages/facebook_pages_controller.dart';
import 'package:beltei_is_app/controllers/menus/history_location/history_location_controller.dart';
import 'package:beltei_is_app/controllers/menus/main_program/school_program_controller.dart';
import 'package:beltei_is_app/controllers/menus/news/news_controller.dart';
import 'package:beltei_is_app/controllers/more/about_us_controller.dart';
import 'package:beltei_is_app/controllers/more/terms_condition_controller.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SchoolProgramController(), permanent: true);
    Get.put(HistoryLocationController(), permanent: true);
    Get.put(ContactController(), permanent: true);
    Get.put(FacebookPagesController(), permanent: true);
    Get.put(NewsController(), permanent: true);
    Get.put(AboutUsController(), permanent: true);
    Get.put(TermsConditionController(), permanent: true);
    Get.put(MainProgramController(), permanent: true);
  }
}
