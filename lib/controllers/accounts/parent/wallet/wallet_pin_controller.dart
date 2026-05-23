import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/screens/accounts/parent/e_wallet/e_wallet_screen.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/screens/accounts/parent/e_wallet/pin_code_screen.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class WalletPinController extends GetxController {
  Rx<MessageResponseModel> checkPin = MessageResponseModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  final storage = GetStorage();

  // Variable
  RxString nextRoute = ''.obs;
  RxString tempPinCode = ''.obs;
  RxString pinCode = ''.obs;
  RxString activeKey = ''.obs;
  RxBool isIncorrect = false.obs;
  final RxInt pinLength = 4.obs;
  final int lockDuration = 30;

  // wallet screen
  final RxBool isHideBalance = false.obs;

  // Top Up Screen
  RxString selectedChildId = ''.obs;
  RxString selectedAmount = '1'.obs;

  RxString filterChildId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    bool? hideBalance = GetStorage().read('hide_balance');

    if (hideBalance != null) {
      isHideBalance.value = hideBalance;
    }
  }

  // ===============================
  // CHECK AND VERIFY PIN
  // ===============================
  Future<void> handleCheckPin() async {
    isLoading(true);
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'security/confirm-pin',
        baseUrl: BaseUrl.parent,
        fields: {
          'pin': pinCode.value,
        },
      );

      checkPin.value = MessageResponseModel.fromJson(response);
      if (checkPin.value.code == 200) {
        tempPinCode.value = pinCode.value;
        HapticFeedback.mediumImpact();
        saveUnlockTime();
        Future.delayed(const Duration(milliseconds: 200), () {
          resetAll();
          Get.back();
          Get.toNamed(nextRoute.value);
        });
      } else {
        HapticFeedback.vibrate();
        isIncorrect.value = true;
        Future.delayed(const Duration(milliseconds: 500), () {
          pinCode.value = '';
        });
      }
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // Function on Tap
  // ===============================
  void onKeyTap(String value) {
    isIncorrect.value = false;
    HapticFeedback.lightImpact();
    if (pinCode.value.length < pinLength.value) {
      pinCode.value += value;
    }

    if (pinCode.value.length == pinLength.value) {
      handleCheckPin();
    }
  }

  // ===============================
  // Function on Backspace
  // ===============================
  void onBackspace() {
    HapticFeedback.mediumImpact();
    if (pinCode.value.isNotEmpty) {
      pinCode.value = pinCode.value.substring(0, pinCode.value.length - 1);
    }
  }

  // ===============================
  // Function on Reset Value
  // ===============================
  void resetAll() {
    pinCode.value = '';
    isIncorrect.value = false;
    activeKey.value = '';
    GetStorage().remove('wallet_pin');
  }

  // ===============================
  // Auto lock after 30 seconds
  // ===============================
  void checkAuthAndNavigate() {
    String? lastUnlockStr = storage.read('last_unlock_time');

    if (lastUnlockStr != null) {
      DateTime lastUnlock = DateTime.parse(lastUnlockStr);
      DateTime now = DateTime.now();

      int difference = now.difference(lastUnlock).inSeconds;

      if (difference < lockDuration) {
        Get.to(() => EWalletScreen());
        return;
      }
    }

    PinCodeModal.show(Get.context!);
  }

  // ===============================
  // Function on Save Unlock Time
  // ===============================
  void saveUnlockTime() {
    storage.write('last_unlock_time', DateTime.now().toIso8601String());
  }
}
