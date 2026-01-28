import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateTodolistController extends GetxController {
  Rx<MessageResponseModel> updateTodoList = MessageResponseModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> handleUpdateTodoList(
    final int todoId,
    final int categoryId,
    final String title,
    final String description,
    final String date,
    final int alert,
    BuildContext context,
  ) async {
    // print("todoId: $todoId categoryId: $categoryId title: $title description: $description date: $date alert: $alert");
    bool isDialogOpen = false;
    isLoading(true);
    if (!isDialogOpen) {
      showLoadingDialog();
    }
    try {
      isDialogOpen = true;
      final response = await BaseApiService().requests(
        endpoint: 'todo/items/update',
        method: Method.post,
        body: {
          "todo_id": todoId,
          if (categoryId != 0) "category_id": categoryId,
          if (title != '') "title": title,
          if (description != '') "description": description,
          if (date != '') "date": date,
          if (alert == 0 || alert == 1) "alert": alert,
        },
      );
      updateTodoList.value = MessageResponseModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    } finally {
      if (isDialogOpen) {
        Get.back();
        isDialogOpen = false;
      }
      isLoading(false);
    }
  }
}
