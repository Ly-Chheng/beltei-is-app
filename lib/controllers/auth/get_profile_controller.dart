import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/configs/secure_local_storage.dart';
import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/auth/get_profile_model.dart';
import 'package:beltei_is_app/models/auth/login_model.dart';
import 'package:beltei_is_app/screens/auth/sign_in_screen.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetProfileController extends GetxController {
  Rx<GetProfileModel> getProfile = GetProfileModel().obs;
  Rx<LoginModel> login = LoginModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> getUserProfile() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/profile',
        method: Method.get,
      );
      getProfile.value = GetProfileModel.fromJson(response);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(Get.context!);
      } else if (response['code'] == 401 && response['status'] == "UNAUTHORIZED") {
        await SecureLocalStorage.instance.delete("access_token");
        GlobalConfig.accessToken = null;
        await getRefreshToken();
        return;
      }
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> getRefreshToken() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/refresh-token',
        method: Method.post,
        isRefreshToken: true,
      );
      await SecureLocalStorage.instance.delete("access_token");
      GlobalConfig.accessToken = null;
      login.value = LoginModel.fromJson(response);
      if (response['code'] == 200) {
        final accessToken = response['data']['access_token'];
        final refreshToken = response['data']['refresh_token'];
        GlobalConfig.saveTokens(
          valueAccess: accessToken,
          valueRefresh: refreshToken,
        );
      } else {
        await GlobalConfig.clearTokens();
        errorMessage("Failed to refresh token");
        return;
      }
    } catch (e) {
      errorMessage(e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteAccount() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/profile/delete',
        method: Method.post,
        body: {
          'reason': 'User requested account deletion',
        },
      );

      if (response['code'] == 200) {
        await GlobalConfig.clearTokens();

        // Navigate safely and remove all previous routes
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Get.offAll(() => SignInScreen(fromMyLearning: false));
        });

        isLoading(false);
      } else {
        errorMessage("Failed to delete account");
        isLoading(false);
      }
    } catch (e) {
      errorMessage(e.toString());
      isLoading(false);
    }
  }
}
