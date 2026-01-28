import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateTodoCategoryController extends GetxController {
  Rx<MessageResponseModel> updateTodoCategory = MessageResponseModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> handleUpdateTodoCategory(
    final int categoryId,
    final String name,
    final String color,
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'todo/categories/update',
        method: Method.post,
        body: {
          "category_id": categoryId,
          "name": name,
          "color": color,
        },
      );
      updateTodoCategory.value = MessageResponseModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
