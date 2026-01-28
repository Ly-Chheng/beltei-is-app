import 'package:beltei_is_app/models/menus/facebook_pages/facebook_page_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class FacebookPagesController extends GetxController {
  // Model with GetX
  Rx<FacebookPageModel> facebookPagesList = FacebookPageModel().obs;
  final Map<String, FacebookPageModel> _facebookPagesCache = {};
  final language = Get.put(ChangeLanguageController());

  // Variables with GetX
  RxInt page = 10.obs;
  var facebookPagesIsLoading = false.obs;
  var facebookPagesErrorMessage = ''.obs;

  // ------------------ GET FACEBOOK PAGES ----------------------
  Future<void> fetchFacebookPages(
    final int pagination,
    final String title, {
    bool forceRefresh = false,
  }) async {
    final lang = language.langKey();

    if (!forceRefresh && _facebookPagesCache.containsKey(lang)) {
      facebookPagesList.value = _facebookPagesCache[lang]!;
      return;
    }

    facebookPagesIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/facebook?pagination=$pagination&title=$title',
        method: Method.get,
      );

      final model = FacebookPageModel.fromJson(response);
      title.isEmpty ? _facebookPagesCache[lang] = model : null;
      facebookPagesList.value = model;
    } catch (e) {
      facebookPagesErrorMessage('something_went_wrong'.tr);
    } finally {
      facebookPagesIsLoading(false);
    }
  }
}
