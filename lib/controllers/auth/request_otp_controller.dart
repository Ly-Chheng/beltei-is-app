import 'package:beltei_is_app/models/auth/request_otp_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class RequestOptController extends GetxController {
  Rx<RequestOTPModel> requestOPT = RequestOTPModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> getOTPrequest(
    final String emailPhone,
    final String emailPhoneType,
    final String deviceId,
    final String deviceName,
    final String platform,
    final String deviceVersion,
  ) async {
    isLoading(true);
    // print(deviceId + deviceName + platform + deviceVersion);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/forgot-password',
        method: Method.post,
        body: {
          if (emailPhoneType == 'email') "email": emailPhone,
          if (emailPhoneType != 'email') "phone_number": emailPhone,
          "device_id": deviceId,
          "device_name": deviceName,
          "platform": platform,
          "device_version": deviceVersion,
        },
      );
      requestOPT.value = RequestOTPModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(false);
    }
  }
}
