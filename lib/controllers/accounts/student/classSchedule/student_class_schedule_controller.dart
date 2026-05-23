import 'package:beltei_is_app/models/accounts/student/classSchedule/student_class_schedule_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class StudentClassScheduleController extends GetxController {
  Rx<StudentClassScheduleModel> studentClassSchedule = StudentClassScheduleModel().obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Rx<DateTime> selectedDate = DateTime.now().obs;
  // ===============================
  // GET STUDENT CLASS SCHEDULE
  // ===============================
  Future<void> fetchStudentClassSchedule({int indexDay = 1, required String? classId}) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-schedule',
        baseUrl: BaseUrl.student,
        method: Method.get,
        query: {
          'index_day': '$indexDay',
          'class_id': '$classId',
        },
      );
      studentClassSchedule.value = StudentClassScheduleModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // GET STUDENT CLASS SCHEDULE
  // ===============================
  Future<void> fetchParentClassSchedule({int indexDay = 1, required String? classId}) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-schedule',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'index_day': '$indexDay',
          'class_id': '$classId',
        },
      );
      studentClassSchedule.value = StudentClassScheduleModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
