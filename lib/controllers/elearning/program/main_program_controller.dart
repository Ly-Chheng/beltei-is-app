import 'package:beltei_is_app/models/menus/elearning/program/main_program_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class MainProgramController extends GetxController {
  Rx<MainProgramModel> mainProgramList = MainProgramModel().obs;
  final Map<String, MainProgramModel> _cacheMainProgram = {};
  final language = Get.put(ChangeLanguageController());

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchMainProgram({bool forceRefresh = false}) async {
    final lang = language.langKey();

    mainProgramList.value = MainProgramModel();

    if (!forceRefresh && _cacheMainProgram.containsKey(lang)) {
      mainProgramList.value = _cacheMainProgram[lang]!;
      return;
    }

    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/mainprogram',
        method: Method.get,
      );
      final data = MainProgramModel.fromJson(response);
      _cacheMainProgram[lang] = data;
      mainProgramList.value = data;
    } catch (e) {
      errorMessage.value = 'Something went wrong';
    } finally {
      isLoading(false);
    }
  }
}
