import 'package:beltei_is_app/models/home/banner_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class BannerController extends GetxController {
  Rx<BannerModel> banners = BannerModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchBanners() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'banner-ads',
        method: Method.get,
      );
      // print(response);
      banners.value = BannerModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
