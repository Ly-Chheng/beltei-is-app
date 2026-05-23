import 'package:beltei_is_app/models/accounts/student/todo/todolist_model.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class StudentTodoListController extends GetxController {
  Rx<TodoListModel> todolist = TodoListModel().obs;
  Rx<MessageResponseModel> deleteTodo = MessageResponseModel().obs;

  var todolistIsLoading = false.obs;
  var todolistErrorMessage = ''.obs;

  var deleteTodoIsLoading = false.obs;
  var deleteTodoErrorMessage = ''.obs;
  RxInt delectedTodoId = 0.obs;

  // ===============================
  // GET STUDENT HOMEWORK
  // ===============================
  Future<void> fetchTodoList(
    int status,
    String title,
    int pagination,
    String filter,
  ) async {
    todolistIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'student/get-todo',
        baseUrl: BaseUrl.school,
        method: Method.get,
        query: {
          "status": status.toString(),
          "pagination": pagination.toString(),
          "title": title,
          "filter": filter,
        },
      );
      todolist.value = TodoListModel.fromJson(response);
    } catch (e) {
      todolistErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      todolistIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT HOMEWORK
  // ===============================
  Future<void> handleDeleteTodo(int todoId) async {
    deleteTodoIsLoading(true);
    delectedTodoId.value = todoId;
    await Future.delayed(const Duration(seconds: 1));
    try {
      final response = await BaseApiService().requests(
        endpoint: 'student/delete',
        baseUrl: BaseUrl.school,
        method: Method.post,
        body: {
          "todo_id": todoId.toString(),
        },
      );
      print(response);
      deleteTodo.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 200) {
        fetchTodoList(0, "", 100, "all");
      }
    } catch (e) {
      deleteTodoErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      deleteTodoIsLoading(false);
    }
  }
}
