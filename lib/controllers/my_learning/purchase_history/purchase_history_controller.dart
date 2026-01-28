import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/purchase_history/purchase_history_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PurchasedHistoryController extends GetxController {
  Rx<PurchaseHistoryModel> paymentHistory = PurchaseHistoryModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchPaymentHistory(
    final int pagination,
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'payments/history?pagination=$pagination',
        method: Method.get,
      );

      paymentHistory.value = PurchaseHistoryModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
