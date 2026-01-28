import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class FeedbackController extends GetxController {
  Rx<MessageResponseModel> feedback = MessageResponseModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> handleFeedback(
    final String remark,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'feedback',
        method: Method.post,
        body: {
          "remark": remark,
        },
      );
      feedback.value = MessageResponseModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
