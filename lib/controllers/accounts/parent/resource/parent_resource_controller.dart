import 'package:beltei_is_app/models/accounts/parent/resource/parent_resourse_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class ParentResourceController extends GetxController {
  Rx<ParentResourceModel> parentResource = ParentResourceModel().obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // ====================
  // GET PARENT RESOURCE
  // ====================
  Future<void> fetchParentResource() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/parent-resource',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );

      final model = ParentResourceModel.fromJson(response);
      model.data?.sort((a, b) {
        DateTime dateA = DateTime.parse(a.date.toString());
        DateTime dateB = DateTime.parse(b.date.toString());
        return dateB.compareTo(dateA);
      });

      parentResource.value = model;
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchParentResource();
  }
}
