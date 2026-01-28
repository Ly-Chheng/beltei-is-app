import 'package:beltei_is_app/models/auth/login_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  Rx<LoginModel> signup = LoginModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> signUpAccount(
    final String firstName,
    final String lastName,
    final String emailPhone,
    final String password,
    final String confirmPassword,
    final String type,
    final String deviceId,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/register',
        method: Method.post,
        body: {
          "firstname": firstName,
          "lastname": lastName,
          if (type == 'email') "email": emailPhone,
          if (type != 'email') "phone_number": emailPhone,
          "password": password,
          "confirm_password": confirmPassword,
          "device_id": deviceId,
        },
      );
      signup.value = LoginModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(false);
    }
  }
}
