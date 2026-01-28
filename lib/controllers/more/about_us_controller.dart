import 'package:beltei_is_app/models/more/about_us_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class AboutUsController extends GetxController {
  Rx<AboutUsModel> about = AboutUsModel().obs;
  final Map<String, AboutUsModel> aboutUs = {};
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  String _langKey() {
    return Get.locale?.languageCode == 'km' ? 'kh' : 'en';
  }

  Future<void> fetchAboutUs() async {
    final lang = _langKey();
    if (aboutUs.containsKey(lang)) {
      about.value = aboutUs[lang]!;
      return;
    }

    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/about',
        method: Method.get,
      );
      final model = AboutUsModel.fromJson(response);
      aboutUs[lang] = model;
      about.value = model;
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
