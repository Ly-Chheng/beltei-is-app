import 'package:beltei_is_app/models/my_learning/menus_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class MyLearningMenusController extends GetxController {
  Rx<MyLearningMenusModel> menusList = MyLearningMenusModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> handleFetchMenus() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/feature-apps',
        method: Method.get,
      );
      menusList.value = MyLearningMenusModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(false);
    }
  }
}
