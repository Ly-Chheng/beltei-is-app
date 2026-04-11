import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/models/auth/login_model.dart';
import 'package:beltei_is_app/models/auth/login_parent_model.dart';
import 'package:beltei_is_app/models/auth/login_sms_model.dart';
import 'package:beltei_is_app/screens/bottomTab/bottom_navigation_bar.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_alert_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  Rx<LoginModel> loginData = LoginModel().obs;
  Rx<LoginSMSModel> loginSMSData = LoginSMSModel().obs;
  Rx<ParentLoginModel> loginSMSParentData = ParentLoginModel().obs;

  var isLoading = false.obs;
  var errorMessage = "".obs;

  Rx<int?> roleId = Rx<int?>(null);
  RxString deviceId = ''.obs;

  /// ========================
  /// MAIN LOGIN FUNCTION
  /// ========================
  Future<void> handleSignin(
    BuildContext context,
    String idCard,
    String password,
    String deviceId,
    int accountId,
    String firebaseToken,
  ) async {
    if (accountId == 0 || accountId == 2) {
      studentLogin(context, idCard, password, deviceId, accountId, firebaseToken); // student | teacher login
    } else {
      parentLoginSMS(idCard, password, deviceId, firebaseToken, accountId); // parent login
    }
  }

  /// ========================
  /// STUDENT LOGIN FUNCTION
  /// ========================
  Future<void> studentLogin(
    BuildContext context,
    String idCard,
    String password,
    String deviceId,
    int accountId,
    String firebaseToken,
  ) async {
    bool isDialogOpen = false;
    isLoading(true);

    if (!isDialogOpen) {
      showLoadingDialog();
      isDialogOpen = true;
    }

    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/login',
        method: Method.post,
        body: {
          "id_card": idCard.toString(),
          "password": password.toString(),
          "device_id": deviceId.toString(),
          "account": accountId.toString(),
          "firebase_token": firebaseToken.toString(),
        },
      );

      loginData.value = LoginModel.fromJson(response);

      if (loginData.value.code == 200) {
        if (accountId == 0) {
          studentLoginSMS(idCard, deviceId, firebaseToken, accountId); // STUDENT LOGIN
        } else {
          teacherLogin(firebaseToken, accountId); // TEACHER LOGIN
        }
      } else {
        if (isDialogOpen) {
          Get.back();
          isDialogOpen = false;
        }

        if (context.mounted) {
          customAlert(
            context: context,
            desc: loginData.value.message ?? 'somethingWrong'.tr,
            onPressed: () => Get.back(),
            color: AppColor().dangerColor,
          );
        }
      }
    } catch (e) {
      if (isDialogOpen) {
        Get.back();
        isDialogOpen = false;
      }
      if (context.mounted) {
        customAlert(
          context: context,
          desc: 'somethingWrong'.tr,
          onPressed: () => Get.back(),
          color: AppColor().dangerColor,
        );
      }
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      if (isDialogOpen) {
        Get.back();
        isDialogOpen = false;
      }
      isLoading(false);
    }
  }

  /// ========================
  /// STUDENT LOGIN (SMS)
  /// ========================
  Future<void> studentLoginSMS(
    String idCard,
    String deviceId,
    String firebaseToken,
    int accountId,
  ) async {
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'refresh-token',
        baseUrl: BaseUrl.student,
        fields: {
          "student_id": idCard.toString(),
          "device_id": deviceId.toString(),
          "firebase_token": firebaseToken.toString(),
        },
      );

      loginSMSData.value = LoginSMSModel.fromJson(response);
      if (loginSMSData.value.code == 200) {
        roleId.value = accountId;
        final smsRefreshToken = loginSMSData.value.token; // SMS Refresh Token
        final accessToken = loginData.value.data?.accessToken;
        final refreshToken = loginData.value.data?.refreshToken;

        final isPasswordChange = loginData.value.data?.isPasswordChanged ?? false;

        GetStorage().write('accountId', accountId.toString());
        GetStorage().write('deviceId', deviceId);
        GetStorage().write('isPasswordChange', isPasswordChange);

        await GlobalConfig.saveTokens(
          valueAccess: accessToken,
          valueRefresh: refreshToken,
          valueFcm: firebaseToken,
          valueSmsRefresh: smsRefreshToken,
        );

        if (Get.isDialogOpen == true) Get.back();

        Get.offAll(() => const BottomNavigationBarScreen());
      } else {
        if (Get.context!.mounted) {
          customAlert(
            context: Get.context!,
            desc: loginSMSData.value.description ?? 'somethingWrong'.tr,
            onPressed: () => Get.back(),
            color: AppColor().dangerColor,
          );
        }
      }
    } catch (e) {
      customAlert(
        context: Get.context!,
        desc: 'somethingWrong'.tr,
        onPressed: () => Get.back(),
        color: AppColor().dangerColor,
      );
    }
  }

  /// ========================
  /// TEACHER LOGIN
  /// ========================
  Future<void> teacherLogin(
    String firebaseToken,
    int accountId,
  ) async {
    final accessToken = loginData.value.data?.accessToken;
    final refreshToken = loginData.value.data?.refreshToken;

    final deviceId = loginData.value.data?.deviceId;
    final isPasswordChange = loginData.value.data?.isPasswordChanged ?? false;

    roleId.value = accountId;

    GetStorage().write('accountId', accountId.toString());
    GetStorage().write('deviceId', deviceId);
    GetStorage().write('isPasswordChange', isPasswordChange);

    await GlobalConfig.saveTokens(
      valueAccess: accessToken,
      valueRefresh: refreshToken,
      valueFcm: firebaseToken,
    );

    Get.offAll(() => const BottomNavigationBarScreen());
  }

  /// ========================
  /// PARENT LOGIN (SMS)
  /// ========================
  Future<void> parentLoginSMS(
    String parentId,
    String password,
    String deviceId,
    String firebaseToken,
    int accountId,
  ) async {
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'login',
        baseUrl: BaseUrl.parent,
        fields: {
          "username": parentId.toString(),
          "password": password.toString(),
          "device_id": deviceId.toString(),
          "firebase_token": firebaseToken.toString(),
          "account": "parent",
        },
      );

      loginSMSParentData.value = ParentLoginModel.fromJson(response);
      if (loginSMSParentData.value.code == 200) {
        roleId.value = accountId;
        final smsRefreshToken = loginSMSParentData.value.data?.token; // SMS Token

        GetStorage().write('accountId', accountId.toString());
        GetStorage().write('deviceId', deviceId);

        await GlobalConfig.saveTokens(
          valueFcm: firebaseToken,
          valueSmsRefresh: smsRefreshToken,
        );

        if (Get.isDialogOpen == true) Get.back();

        Get.offAll(() => const BottomNavigationBarScreen());
      } else {
        if (Get.context!.mounted) {
          customAlert(
            context: Get.context!,
            desc: loginSMSParentData.value.description ?? 'somethingWrong'.tr,
            onPressed: () => Get.back(),
            color: AppColor().dangerColor,
          );
        }
      }
    } catch (e) {
      customAlert(
        context: Get.context!,
        desc: 'somethingWrong'.tr,
        onPressed: () => Get.back(),
        color: AppColor().dangerColor,
      );
    }
  }

  /// ========================
  /// LOGOUT FUNCTION
  /// ========================
  Future<void> logout() async {
    showLoadingDialog();

    await Future.delayed(const Duration(seconds: 2), () async {
      await GlobalConfig.clearTokens();

      roleId.value = null;
      GlobalConfig.accessToken = null;
      GlobalConfig.refreshToken = null;
      GlobalConfig.fcmToken = null;
      GlobalConfig.smsRefreshToken = null;

      GetStorage().remove('deviceId');
      GetStorage().remove('accountId');
      Get.offAll(() => const BottomNavigationBarScreen());
    });
  }
}
