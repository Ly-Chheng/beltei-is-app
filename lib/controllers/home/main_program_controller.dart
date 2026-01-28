import 'package:beltei_is_app/models/home/main_program_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class MainProgramController extends GetxController {
  Rx<MainProgramModel> categories = MainProgramModel().obs;
  final Map<String, MainProgramModel> cacheMainProgram = {};
  final language = Get.put(ChangeLanguageController());

  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchMainProgram() async {
    final lang = language.langKey();

    if (cacheMainProgram.containsKey(lang)) {
      categories.value = cacheMainProgram[lang]!;
      return;
    }
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'main-programs',
        method: Method.get,
      );

      final model = MainProgramModel.fromJson(response);
      cacheMainProgram[lang] = model;
      categories.value = model;
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
