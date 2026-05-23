import 'package:beltei_is_app/models/accounts/student/examSchedule/student_exam_schedule_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class StudentExamScheduleController extends GetxController {
  Rx<StudentExamScheduleModel> studentExamSchedule = StudentExamScheduleModel().obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // ===============================
  // GET STUDENT CLASS SCHEDULE
  // ===============================
  Future<void> fetchStudentExamSchedule(
    String schoolId,
    String gradeLevelId,
    int page,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-exam-schedule',
        baseUrl: BaseUrl.student,
        method: Method.get,
        query: {
          'school_id': schoolId,
          'grade_level_id': gradeLevelId,
          'page': '1',
        },
      );
      studentExamSchedule.value = StudentExamScheduleModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // GET STUDENT CLASS SCHEDULE
  // ===============================
  Future<void> fetchParentExamSchedule(
    String schoolId,
    String gradeLevelId,
    int page,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-exam-schedule',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'school_id': schoolId,
          'grade_level_id': gradeLevelId,
          'page': '1',
        },
      );
      studentExamSchedule.value = StudentExamScheduleModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
