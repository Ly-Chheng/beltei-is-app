import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get baseUrl => dotenv.env['API_BASE_URL'] ?? '';
  static String get apiBELTEIISBaseUrl => dotenv.env['BELTEI_IS_BASE_URL'] ?? '';
  static String get API_URL_SYS_PARENT => dotenv.env['API_URL_SYS_PARENT'] ?? '';
  static String get API_URL_SYS_STUDENT => dotenv.env['API_URL_SYS_STUDENT'] ?? '';
  static String get API_URL_SYS_PAYMENT => dotenv.env['API_URL_SYS_PAYMENT'] ?? '';
}
