import 'package:beltei_is_app/models/auth/verify_otp_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class VerifyOtpController extends GetxController {
  Rx<VerifyOTPModel> verifyOTP = VerifyOTPModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> verifyOTPcode(
    final String emailPhone,
    final int digitCode,
    final String emailPhoneType,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/verify-otp',
        method: Method.post,
        body: {
          if (emailPhoneType == 'email') "email": emailPhone,
          if (emailPhoneType != 'email') "phone_number": emailPhone,
          "verify_code": digitCode,
        },
      );
      verifyOTP.value = VerifyOTPModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(false);
    }
  }
}
