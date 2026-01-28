import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/todo/todo_category_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodoCategoryController extends GetxController {
  Rx<TodoCategoryModel> todoCategory = TodoCategoryModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchTodoCategory(
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'todo/categories',
        method: Method.get,
      );

      todoCategory.value = TodoCategoryModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
      // print(e);
    }
  }
}
