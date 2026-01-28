import 'package:beltei_is_app/controllers/token_remove_controller.dart';
import 'package:beltei_is_app/models/my_learning/todo/todolist_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TodolistController extends GetxController {
  Rx<TodoListModel> todolist = TodoListModel().obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  Future<void> fetchTodolist(
    BuildContext context,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'todo/items',
        method: Method.get,
      );
      todolist.value = TodoListModel.fromJson(response);
      isLoading(false);
      if (response['code'] == 401 && response['status'] == "FORCE_LOGOUT") {
        TokenWatcher().handleLoginByOtherDevices(context);
      }
    } catch (e) {
      isLoading(true);
    }
  }
}
