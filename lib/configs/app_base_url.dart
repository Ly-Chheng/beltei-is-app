import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get baseUrl => dotenv.env['API_BASE_URL'] ?? '';
  static String get apiBELTEIISBaseUrl => dotenv.env['BELTEI_IS_BASE_URL'] ?? '';
}
