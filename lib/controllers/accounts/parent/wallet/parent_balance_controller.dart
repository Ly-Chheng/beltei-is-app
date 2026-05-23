import 'package:beltei_is_app/models/accounts/parent/wallet/history_transaction_model.dart';
import 'package:beltei_is_app/models/accounts/parent/wallet/parent_balance_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class ParentBalanceController extends GetxController {
  Rx<ParentBalanceModel> parentBalance = ParentBalanceModel().obs;
  Rx<ParentHistoryTransactionModel> histroyTransaction = ParentHistoryTransactionModel().obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  var historyIsLoading = false.obs;
  var historyErrorMessage = ''.obs;

  // ====================
  // GET PARENT BALANCE
  // ====================
  Future<void> fetchParentBalance() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'balance/get-profile',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );

      parentBalance.value = ParentBalanceModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ====================
  // GET PARENT BALANCE
  // ====================
  Future<void> fetchHistroyTransaction(String studentId, int page) async {
    historyIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'balance/getbalance_transaction',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'student_id': studentId,
          'page': page.toString(),
        }
      );
      histroyTransaction.value = ParentHistoryTransactionModel.fromJson(response);
    } catch (e) {
      historyErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      historyIsLoading(false);
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchParentBalance();
  }
}
