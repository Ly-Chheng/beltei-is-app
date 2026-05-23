import 'package:beltei_is_app/models/accounts/student/payment/student_payment_history_model.dart';
import 'package:beltei_is_app/models/accounts/student/payment/student_payment_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class ParentPaymentController extends GetxController {
  Rx<StudentPaymentModel> parentPayment = StudentPaymentModel().obs;
  Rx<StudentPaymentHistoryModel> parentPaymentHistory = StudentPaymentHistoryModel().obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  var historyIsLoading = false.obs;
  var historyErrorMessage = ''.obs;

  // ===============================
  // GET STUDENT PAYMENT
  // ===============================
  Future<void> fetchStudentPayment() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'balance/get-next-payment',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );
      parentPayment.value = StudentPaymentModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // GET STUDENT PAYMENT HISTORY
  // ===============================
  Future<void> fetchStudentPaymentHistory() async {
    historyIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'balance/get-payment-history',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );
      parentPaymentHistory.value = StudentPaymentHistoryModel.fromJson(response);
    } catch (e) {
      historyErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      historyIsLoading(false);
    }
  }
}
