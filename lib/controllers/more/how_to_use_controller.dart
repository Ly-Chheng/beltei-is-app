import 'package:beltei_is_app/models/more/how_to_use_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class HowToUseController extends GetxController {
  Rx<HowToUseModel> howToUse = HowToUseModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchHowToUse() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/how-to-use',
        method: Method.get,
      );
      howToUse.value = HowToUseModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
