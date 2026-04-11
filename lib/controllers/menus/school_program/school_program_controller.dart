import 'package:beltei_is_app/models/menus/school_program/school_program_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class SchoolProgramController extends GetxController {
  Rx<SchoolProgramModel> mainProgramList = SchoolProgramModel().obs;

  final Map<String, SchoolProgramModel> _cache = {};

  final language = Get.put(ChangeLanguageController());

  var mainProgramsIsLoading = false.obs;
  var mainProgramsErrorMessage = ''.obs;

  Future<void> fetchSchoolProgram({bool forceRefresh = false}) async {
    final lang = language.langKey();

    mainProgramList.value = SchoolProgramModel();
    mainProgramsErrorMessage.value = '';

    if (!forceRefresh && _cache.containsKey(lang)) {
      mainProgramList.value = _cache[lang]!;
      return;
    }

    mainProgramsIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/schoolprogram',
        method: Method.get,
      );

      final model = SchoolProgramModel.fromJson(response);
      _cache[lang] = model;
      mainProgramList.value = model;
    } catch (e) {
      mainProgramsErrorMessage(e.toString());
    } finally {
      mainProgramsIsLoading(false);
    }
  }
}
