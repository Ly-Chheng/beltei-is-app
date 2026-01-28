import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/configs/secure_local_storage.dart';
import 'package:beltei_is_app/controllers/auth/get_profile_controller.dart';
import 'package:beltei_is_app/models/payment/price_term_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class PriceTermController extends GetxController {
  Rx<PriceTermModel> priceTermList = PriceTermModel().obs;
  final refreshTokenFunc = Get.put(GetProfileController());
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchPriceTerm(
    final int gradeLevelId,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'term/price?grade_level_id=$gradeLevelId',
        method: Method.get,
      );
      priceTermList.value = PriceTermModel.fromJson(response);
      if (response['code'] == 401 && response['status'] == "UNAUTHORIZED") {
        await SecureLocalStorage.instance.delete("access_token");
        GlobalConfig.accessToken = null;
        refreshTokenFunc.getRefreshToken();
        return;
      }
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
