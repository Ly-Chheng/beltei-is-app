import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/models/more/how_to_use_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class HowToUseController extends GetxController {
  Rx<HowToUseModel> howToUse = HowToUseModel().obs;

  final Map<String, HowToUseModel> _cacheHowToUse = {};
  final language = Get.put(ChangeLanguageController());

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchHowToUse({bool forceRefresh = false}) async {
    final lang = language.langKey();

    howToUse.value = HowToUseModel();

    if (_cacheHowToUse.containsKey(lang) && !forceRefresh) {
      howToUse.value = _cacheHowToUse[lang]!;
      return;
    }
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/helps',
        method: Method.get,
      );
      howToUse.value = HowToUseModel.fromJson(response);
      _cacheHowToUse[lang] = howToUse.value;
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
