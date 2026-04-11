import 'package:beltei_is_app/models/more/social_media_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class SocialMediaController extends GetxController {
  Rx<SocialMediaModel> socialMedia = SocialMediaModel().obs;
  SocialMediaModel? _cachedData;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchSocialMedia({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedData != null) {
      socialMedia.value = _cachedData!;
      return; // ចាកចេញពី Function ដោយមិនបាច់ហៅ API
    }

    isLoading(true);
    errorMessage.value = '';

    try {
      final response = await BaseApiService().requests(
        endpoint: 'guest/list-social-media',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );
      socialMedia.value = SocialMediaModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
