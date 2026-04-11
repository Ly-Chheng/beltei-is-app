import 'package:beltei_is_app/screens/menus/admission/admission_screen.dart';
import 'package:beltei_is_app/screens/menus/contacts/contact_screen.dart';
import 'package:beltei_is_app/screens/menus/elearning/program/main_program_screen.dart';
import 'package:beltei_is_app/screens/menus/facebook_pages/facebooks_pages_screen.dart';
import 'package:beltei_is_app/screens/menus/history_location/campuses_screen.dart';
import 'package:beltei_is_app/screens/menus/job_opportunity/job_opportunity_screen.dart';
import 'package:beltei_is_app/screens/menus/school_program/school_program_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_screen.dart';
import 'package:beltei_is_app/screens/menus/tuition_fees/tuition_fees_screen.dart';

List<Map<String, dynamic>> menusTop = [
  {
    'label': 'news',
    'icon': 'assets/images/menus/news.png',
    'routeName': NewsScreen(),
    'isElearning': false,
    'topLeftRadius': 10.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'main_program',
    'icon': 'assets/images/menus/main_program.png',
    'routeName': SchoolProgramScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'admission',
    'icon': 'assets/images/menus/admission.png',
    'routeName': AdmissionScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'tuitionfees',
    'icon': 'assets/images/menus/fees.png',
    'routeName': TuitionFeeScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 10.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
];

List<Map<String, dynamic>> menusMiddle = [
  {
    'label': 'history_location',
    'icon': 'assets/images/menus/about.png',
    'routeName': CampusesScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': '',
    'icon': 'assets/images/menus/elearning.png',
    'routeName': MainProgramScreen(),
    'isElearning': true,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'contact',
    'icon': 'assets/images/menus/contact.png',
    'routeName': ContactScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
];

List<Map<String, dynamic>> menusBottom = [
  {
    'label': 'website',
    'icon': 'assets/images/menus/website.png',
    'routeName': 'https://www.belteigroup.com.kh/index2.html',
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 10.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'facebook',
    'icon': 'assets/images/menus/social_media.png',
    'routeName': FacebooksPagesScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'video_youtube',
    'icon': 'assets/images/menus/video.png',
    'routeName': 'https://www.youtube.com/c/BELTEIGROUP',
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 0.0,
  },
  {
    'label': 'job_opportunity',
    'icon': 'assets/images/menus/job_opp.png',
    'routeName': JobOpportunityScreen(),
    'isElearning': false,
    'topLeftRadius': 0.0,
    'topRightRadius': 0.0,
    'bottomLeftRadius': 0.0,
    'bottomRightRadius': 10.0,
  },
];
