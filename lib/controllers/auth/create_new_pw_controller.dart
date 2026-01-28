import 'package:beltei_is_app/models/auth/create_new_pw_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:get/get.dart';

class CreateNewPwController extends GetxController {
  Rx<CreateNewPasswordModel> createNewPassword = CreateNewPasswordModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> createNewPasswords(
    final String emailPhoneType,
    final String emailPhone,
    final String newPassword,
    final String confirmNewPassword,
    final String resetToken,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/reset_password',
        method: Method.post,
        body: {
          if (emailPhoneType == 'email') "email": emailPhone,
          if (emailPhoneType != 'email') "phone_number": emailPhone,
          "new_password": newPassword,
          "confirm_password": confirmNewPassword,
          "reset_token": resetToken,
        },
      );
      createNewPassword.value = CreateNewPasswordModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
      showLoadingDialog();
    }
  }
}
