import 'package:beltei_is_app/models/more/faqs_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class FaqsController extends GetxController {
  Rx<FAQsModel> faqs = FAQsModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchFAQs(
    final String title,
    final int pagination,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/faqs?title=$title&pagination=$pagination',
        method: Method.get,
      );
      // print(response);
      faqs.value = FAQsModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      // print(e);
      isLoading(true);
    }
  }
}
