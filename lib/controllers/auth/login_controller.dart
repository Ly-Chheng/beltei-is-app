import 'package:beltei_is_app/models/auth/login_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  Rx<LoginModel> login = LoginModel().obs;
  var errorMessage = ''.obs;
  RxBool isLoading = false.obs;

  Future<void> loginAccount({
    String? emailPhone,
    String? password,
    String? providerType,
    String? provideId,
    String? firstName,
    String? lastName,
    String? profileUrl,
    String? deviceId,
  }) async {
    // BODY REQUEST WITH GOOGLE
    final bodyWithGoogle = {
      "email": emailPhone,
      "provider": providerType,
      "provider_id": provideId,
      "firstname": firstName,
      "lastname": lastName,
      "photoURL": profileUrl,
      "device_id": deviceId,
    };

    // BODY WITH EMAIL & PASSWORD
    final bodyWithEmailPassword = {
      "email": emailPhone,
      "password": password,
      "device_id": deviceId,
    };

    try {
      isLoading(true);
      final response = await BaseApiService().requests(
        endpoint: 'auth/login',
        method: Method.post,
        body: providerType == 'google.com' ? bodyWithGoogle : bodyWithEmailPassword,
      );
      if (response['code'] == 200) {
        login.value = LoginModel.fromJson(response);
        errorMessage.value = 'success_login'.tr;
        isLoading.value = false;
      } else {
        errorMessage.value = response?['message'] as String? ?? 'somethingWrong'.tr;
        isLoading.value = false;
      }
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
      isLoading.value = false;
    }
  }
}
