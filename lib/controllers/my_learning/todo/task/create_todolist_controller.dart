import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateTodolistController extends GetxController {
  Rx<MessageResponseModel> createTodoList = MessageResponseModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> handleCreateTodoList(
    final int categoryId,
    final String title,
    final String description,
    final String date,
    final int alert,
    BuildContext context,
  ) async {
    // print("categoryId: $categoryId title: $title description: $description date: $date alert: $alert");
    bool isDialogOpen = false;
    isLoading(true);
    if (!isDialogOpen) {
      showLoadingDialog();
    }
    try {
      isDialogOpen = true;
      final response = await BaseApiService().requests(
        endpoint: 'todo/items/create',
        method: Method.post,
        body: {
          "category_id": categoryId,
          "title": title,
          "description": description,
          "date": date,
          "alert": alert,
        },
      );
      createTodoList.value = MessageResponseModel.fromJson(response);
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
