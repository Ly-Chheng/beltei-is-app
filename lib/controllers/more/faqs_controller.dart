import 'package:beltei_is_app/models/more/faqs_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class FaqsController extends GetxController {
  Rx<FAQsModel> faqs = FAQsModel().obs;

  var isLoading = false.obs;
  var isLoadingMore = false.obs;
  var errorMessage = ''.obs;
  var hasMore = true.obs;

  Future<void> fetchFAQs(int page) async {
    if (!hasMore.value && page != 1) return;
    try {
      if (page == 1) {
        isLoading(true);
        hasMore(true); // reset on refresh
      } else {
        isLoadingMore(true);
      }

      final response = await BaseApiService().requests(
        endpoint: 'home/getlist-faq?&page=$page',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );

      final newData = FAQsModel.fromJson(response);

      if (newData.data == null || newData.data!.isEmpty) {
        hasMore(false);
      } else {
        hasMore(true);
      }

      if (page == 1) {
        faqs.value = newData;
        hasMore.value = true;
      } else {
        faqs.value.data!.addAll(newData.data!);
        faqs.refresh();
      }
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
      isLoadingMore(false);
    }
  }
}
