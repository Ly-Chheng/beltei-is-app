import 'package:beltei_is_app/models/menus/banner/banner_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class BannerController extends GetxController {
  Rx<BannerModel> banners = BannerModel().obs;
  BannerModel? cacheBanners;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchBanners() async {
    if (cacheBanners != null) {
      banners.value = cacheBanners!;
      return;
    }
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/banner',
        method: Method.get,
      );
      final bannerList = BannerModel.fromJson(response);
      cacheBanners = bannerList;
      banners.value = bannerList;
      isLoading(false);
    } catch (e) {
      print(e);
      isLoading(true);
    }
  }
}
