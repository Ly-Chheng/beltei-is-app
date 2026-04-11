import 'dart:async';
import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:beltei_is_app/controllers/global/token_remove_controller.dart';
import 'package:beltei_is_app/models/payment/check_transaction_model.dart';
import 'package:beltei_is_app/models/payment/checkout_model.dart';
import 'package:beltei_is_app/models/payment/paymentMethod/aba_pay_model.dart';
import 'package:beltei_is_app/models/payment/paymentMethod/khqr_model.dart';
import 'package:beltei_is_app/screens/menus/elearning/payment/khqr_screen.dart';
import 'package:beltei_is_app/screens/menus/elearning/payment/success_modal.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

StreamSubscription? sub;

class PaymentController extends GetxController with WidgetsBindingObserver {
  /// ----------
  ///  VARIABLES
  /// ----------
  Rx<KHQRModel> enrollNowData = KHQRModel().obs;
  Rx<ABAPayModel> abaPayData = ABAPayModel().obs;
  Rx<CheckoutModel> checkoutData = CheckoutModel().obs;
  Rx<CheckTransactionModel> checkTranStatus = CheckTransactionModel().obs;

  Timer? _timer;
  int retryCount = 0;
  final appLinks = AppLinks();
  var isLoadingaddtoCard = true.obs;
  RxString amountPaids = ''.obs;
  RxString transactionIds = ''.obs;
  RxString paymentMethodModal = ''.obs;

  /// -------------------------------------
  ///  TRACKING PAYMENT RETURN DEEPLINK
  /// -------------------------------------
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    // Listen for deep links (ABA return)
    sub = appLinks.uriLinkStream.listen((Uri? uri) async {
      if (uri == null) return;
    });
  }

  /// --------------------------------------------------------
  ///  TRACKING PAYMENT OF FOREGROUND STATE & BACKGROUND STATE
  /// --------------------------------------------------------
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (transactionIds.value.isNotEmpty) return;
    if (state == AppLifecycleState.paused) {
      _timer?.cancel();
      _timer = null;
    } else if (state == AppLifecycleState.resumed) {
      startPolling(int.parse(checkoutData.value.data!.tranId!), Get.context!, paymentMethodModal.value, amountPaids.value);
    }
  }

  /// ----------------------------------------------
  ///  CLOSE TIMER POLLING WHEN CLOSE PAYMENT SCREEN
  /// ----------------------------------------------
  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _timer = null;
    sub?.cancel();
    super.onClose();
  }

  /// ------------------------
  ///  HANDLE CHECKOUT PAYMENT
  /// ------------------------
  Future<void> coursePayNow({
    required int termId,
    required int gradeLevelId,
    required String paymentMethod,
    required String amountPaid,
    required String paymentTitle,
    required BuildContext context,
  }) async {
    showPaymentProcessingDialog(context, onClose);
    isLoadingaddtoCard(true);
    amountPaids.value = amountPaid;
    transactionIds.value = '';
    paymentMethodModal.value = paymentMethod == 'cards' ? 'Credit/Debit Card' : 'ABA KHQR';
    try {
      final response = await BaseApiService().requests(
        endpoint: 'payments/checkout',
        method: Method.post,
        body: {
          "term_id": termId,
          "grade_level_id": gradeLevelId,
          "payment_method": paymentMethod,
        },
      );

      enrollNowData.value = KHQRModel.fromJson(response);
      abaPayData.value = ABAPayModel.fromJson(response);
      checkoutData.value = CheckoutModel.fromJson(response);
      isLoadingaddtoCard(false);

      if (response['code'] == 200) {
        final deepLink = checkoutData.value.data!.abapayDeeplink ?? '';
        final qrCode = checkoutData.value.data!.checkoutQrUrl ?? '';
        final cardsUrl = checkoutData.value.data!.checkoutCardsUrl ?? '';
        final transactionId = checkoutData.value.data!.tranId ?? '';

        if (cardsUrl.isNotEmpty) {
          if (_timer != null) {
            _timer?.cancel();
            _timer = null;
          }
          // open credit/debit card

          Get.to(() => KhqrScreen(
                title: 'Credit/Debit Card',
                khqrUrl: cardsUrl,
                transactionId: transactionId,
                amountPaid: amountPaid,
                paymentMethod: paymentMethodModal.value,
              ))?.then((_) {
            Get.back();
          });
        } else {
          // check deeplink
          checkDeepLink(transactionId, deepLink, qrCode, amountPaid, context);
        }
      } else if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      } else {
        isLoadingaddtoCard(false);
        Get.back();
        showSnackBar(
          context: context,
          title: response['message'].toString(),
        );
      }
    } catch (e) {
      isLoadingaddtoCard(false);
      Get.back();
    }
  }

  /// -----------------------
  ///  CHECK DEEPLINK PAYMENT
  /// -----------------------
  Future<void> checkDeepLink(
    String transactionId,
    String deepLink,
    String qrCode,
    String amountPaid,
    BuildContext context,
  ) async {
    try {
      final Uri url = Uri.parse(deepLink);

      /// ANDROID DEVICES
      if (Platform.isAndroid) {
        try {
          _timer?.cancel();
          _timer = null;
          await launchUrl(url);

          startPolling(int.parse(transactionId), Get.context!, paymentMethodModal.value, amountPaid);
          return;
        } catch (e) {
          if (_timer != null) {
            _timer?.cancel();
            _timer = null;
          }
          Get.to(() => KhqrScreen(
                title: 'ABA KHQR',
                khqrUrl: qrCode,
                transactionId: transactionId,
                amountPaid: amountPaid,
                paymentMethod: paymentMethodModal.value,
              ))?.then((_) {
            Get.back();
          });
        }
      }

      /// IOS DEVICES
      if (await canLaunchUrl(url)) {
        _timer?.cancel();
        _timer = null;
        await launchUrl(url);

        startPolling(int.parse(transactionId), Get.context!, paymentMethodModal.value, amountPaid);
        return;
      } else {
        if (_timer != null) {
          _timer?.cancel();
          _timer = null;
        }

        Get.to(() => KhqrScreen(
              title: 'ABA KHQR',
              khqrUrl: qrCode,
              transactionId: transactionId,
              amountPaid: amountPaid,
              paymentMethod: paymentMethodModal.value,
            ))?.then((_) {
          Get.back();
        });
      }
    } catch (e) {
      debugPrint('Check deeplink error: - $e');
    }
  }

  /// -----------------------
  ///  HANDLE POLLING PAYMENT
  /// -----------------------
  void startPolling(
    int transactionId,
    BuildContext context,
    String paymentMethod,
    String amountPaid,
  ) async {
    _timer?.cancel();
    retryCount = 0;

    // Prevent duplicate polling ONLY if SAME transaction
    if (transactionIds.value == transactionId.toString()) return;

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      retryCount++;
      // print('retryCount: $retryCount');
      await checkTransaction(transactionId, context, paymentMethod, amountPaid);
    });
  }

  /// -------------------------------
  ///  HANDLE TRACKING PAYMENT STATUS
  /// -------------------------------
  Future<void> checkTransaction(int transactionId, BuildContext context, String paymentMethod, String amountPaid) async {
    try {
      final response = await BaseApiService().requests(
        endpoint: 'payments/check?tran_id=$transactionId',
        method: Method.get,
      );
      checkTranStatus.value = CheckTransactionModel.fromJson(response);

      if (response['code'] == 200) {
        final status = response['data']['status'];
        final tranId = response['data']['tran_id'].toString();

        if (status == 'success' || status == 'paid') {
          _timer?.cancel();
          _timer = null;
          transactionIds.value = tranId;

          if (context.mounted) {
            showPaymentModal(context, paymentMethod, amountPaid, 'success', transactionId);
          }
          return;
        }

        if (status == 'failed') {
          _timer?.cancel();
          _timer = null;
          transactionIds.value = tranId;
          if (context.mounted) {
            showPaymentModal(context, paymentMethod, amountPaid, 'failed', transactionId);
          }
          return;
        }
      }
    } catch (e) {
      debugPrint('Check transaction error: - $e');
    }
  }

  /// ---------------------------------
  ///  LIST OF AVAILABLE PAYMENT METHODS
  /// ----------------------------------
  final List<Map<String, dynamic>> paymentMethods = [
    {
      'title': 'ABA KHQR',
      'payment_method': 'abapay_khqr_deeplink',
      'subtitle': 'scan_to_pay'.tr,
      'icon': 'assets/images/payment/aba_khqr.png',
    },
    {
      'title': 'Credit/Debit Card',
      'payment_method': 'cards',
      'subtitle': 'Pay with Credit/Debit Card',
      'icon': 'assets/images/payment/credit_card.png',
    },
  ];
}

void showPaymentProcessingDialog(
  BuildContext context,
  VoidCallback onCancel,
) {
  Get.dialog(
    barrierDismissible: false,
    Center(
      child: Container(
        width: MediaQuery.of(context).size.width * (context.isTablet ? 0.5 : 0.8),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppTheme().cardTheme,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            CircularProgressIndicator(
              strokeWidth: 5,
              strokeCap: StrokeCap.round,
              color: AppColor().primaryColor,
            ),

            const SizedBox(height: 16),

            TextButton(
              onPressed: null,
              child: Text(
                'payment_processing'.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).descriptionLargeSize,
                  fontFamily: AppFontStyle().fontMedium,
                  color: AppTheme().textTheme,
                ),
              ),
            ),

            const SizedBox(height: 8),

            TextButton(
              onPressed: null,
              child: Text(
                'payment_processing_message'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize,
                  color: AppColor().secondaryText,
                  fontFamily: AppFontStyle().fontRegular,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Cancel button (shown immediately or after delay – see below)
            TextButton(
              onPressed: () {
                Get.back();
                onCancel();
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Container(
                alignment: Alignment.center,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColor().dangerColor.withOpacity(0.1),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'cancel_payment'.tr,
                  style: TextStyle(
                    color: AppColor().dangerColor,
                    fontFamily: AppFontStyle().fontMedium,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
