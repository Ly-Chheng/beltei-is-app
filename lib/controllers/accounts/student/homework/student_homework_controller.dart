import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/student/homework/student_homework_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StudentHomeworkController extends GetxController {
  Rx<StudentHomeworkModel> studentHomework = StudentHomeworkModel().obs;
  final accountId = GetStorage().read('accountId');

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  RxInt page = 1.obs;

  // ===============================
  // GET STUDENT HOMEWORK
  // ===============================
  Future<void> fetchStudentHomework(
    String studentId,
    String classId,
    int page,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-homework',
        baseUrl: BaseUrl.student,
        method: Method.get,
        query: {
          'student_id': studentId,
          'class_id': classId,
          'page': page.toString(),
        },
      );
      studentHomework.value = StudentHomeworkModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // GET STUDENT HOMEWORK
  // ===============================
  Future<void> fetchParentHomework(
    String studentId,
    String classId,
    int page,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-homework',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'student_id': studentId,
          'class_id': classId,
          'page': page.toString(),
        },
      );
      studentHomework.value = StudentHomeworkModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    super.onInit();
    final globalCon = Get.put(GlobalController());
    if (accountId == 0) {
      fetchStudentHomework(
        globalCon.studentId.value,
        globalCon.classId.value,
        page.value,
      );
    } else {
      fetchParentHomework(
        globalCon.studentId.value,
        globalCon.classId.value,
        page.value,
      );
    }
  }
}
