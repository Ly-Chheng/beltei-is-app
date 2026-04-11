import 'package:beltei_is_app/models/more/about_us_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class AboutUsController extends GetxController {
  Rx<AboutUsModel> about = AboutUsModel().obs;

  final Map<String, AboutUsModel> aboutUs = {};
  final language = Get.put(ChangeLanguageController());

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchAboutUs() async {
    final lang = language.langKey();

    about.value = AboutUsModel();

    if (aboutUs.containsKey(lang)) {
      about.value = aboutUs[lang]!;
      return;
    }

    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/abouts',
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
