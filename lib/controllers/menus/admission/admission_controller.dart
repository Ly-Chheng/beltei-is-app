import 'package:beltei_is_app/models/menus/admission/admission_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class AdmissionController extends GetxController {
  Rx<AdmissionModel> admissionList = AdmissionModel().obs;
  final Map<String, AdmissionModel> _cacheAdmission = {};
  final language = Get.put(ChangeLanguageController());
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchAdmission({bool forceRefresh = false}) async {
    final lang = language.langKey();

    admissionList.value = AdmissionModel();
    errorMessage.value = '';

    if (!forceRefresh && _cacheAdmission.containsKey(lang)) {
      admissionList.value = _cacheAdmission[lang]!;
      return;
    }
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/admission',
        method: Method.get,
      );
      final bannerList = AdmissionModel.fromJson(response);
      _cacheAdmission[lang] = bannerList;
      admissionList.value = bannerList;
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
