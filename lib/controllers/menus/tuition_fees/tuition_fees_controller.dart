import 'package:beltei_is_app/models/menus/tuition_fees/tuition_fees_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class TuitionFeesController extends GetxController {
  Rx<TuitionFeesModel> tuitionFeeList = TuitionFeesModel().obs;
  final Map<String, TuitionFeesModel> _cacheTuitionFees = {};
  final language = Get.put(ChangeLanguageController());
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchTuitionFees({bool forceRefresh = false}) async {
    final lang = language.langKey();

    tuitionFeeList.value = TuitionFeesModel();

    if (!forceRefresh && _cacheTuitionFees.containsKey(lang)) {
      tuitionFeeList.value = _cacheTuitionFees[lang]!;
      return;
    }
    
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/tuition',
        method: Method.get,
      );
      final bannerList = TuitionFeesModel.fromJson(response);
      _cacheTuitionFees[lang] = bannerList;
      tuitionFeeList.value = bannerList;
    } catch (e) {
      errorMessage.value = 'Something went wrong';
    } finally {
      isLoading(false);
    }
  }
}
