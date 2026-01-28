import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/purchase_history/purchase_history_detail_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PurchaseHistoryDetailController extends GetxController {
  Rx<PurchaseHistoryDetailModel> paymentHistoryDetail = PurchaseHistoryDetailModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchPaymentHistoryDetail(
    final int purchaseId,
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'payments/history/detail?payment_id=$purchaseId',
        method: Method.get,
      );
      paymentHistoryDetail.value = PurchaseHistoryDetailModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
