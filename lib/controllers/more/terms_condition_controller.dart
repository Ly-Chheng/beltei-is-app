import 'package:beltei_is_app/models/more/terms_condition_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class TermsConditionController extends GetxController {
  Rx<TermsConditionModel> termsCondition = TermsConditionModel().obs;
  final Map<String, TermsConditionModel> cacheTermsCondition = {};

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  String _langKey() {
    return Get.locale?.languageCode == 'km' ? 'km' : 'en';
  }

  Future<void> handleTermsCondition() async {
    final lang = _langKey();

    if (cacheTermsCondition.containsKey(lang)) {
      termsCondition.value = cacheTermsCondition[lang]!;
      return;
    }

    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/term-condition',
        method: Method.get,
      );
      final model = TermsConditionModel.fromJson(response);
      cacheTermsCondition[lang] = model;
      termsCondition.value = model;
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
