import 'package:beltei_is_app/models/accounts/student/attendance/student_attendance_model.dart';
import 'package:beltei_is_app/models/accounts/student/attendance/student_attendance_report_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentAttendanceController extends GetxController {
  Rx<StudentAttendanceModel> studentAttendance = StudentAttendanceModel().obs;
  Rx<StudentAttendanceReportModel> studentAttendanceReport = StudentAttendanceReportModel().obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  RxBool reportIsLoading = false.obs;
  RxString reportErrorMessage = ''.obs;

  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxString selectedClassId = '0'.obs;
  RxString selectedClassName = ''.obs;
  RxString selectedClassProgram = ''.obs;
  RxString reportType = 'monthly'.obs;

  // ===============================
  // GET STUDENT ATTENDANCE
  // ===============================
  Future<void> fetchStudentAttendance() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-attendance',
        baseUrl: BaseUrl.student,
        method: Method.get,
        query: {
          'date': '$selectedDate',
        },
      );
      studentAttendance.value = StudentAttendanceModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // GET STUDENT ATTENDANCE
  // ===============================
  Future<void> fetchStudentAttendanceReport(String classId) async {
    reportIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-class-attendance',
        baseUrl: BaseUrl.student,
        method: Method.get,
        query: {
          'date': '$selectedDate',
          'class_id': classId,
          'report': '$reportType',
        },
      );
      studentAttendanceReport.value = StudentAttendanceReportModel.fromJson(response);
    } catch (e) {
      reportErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      reportIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT ATTENDANCE
  // ===============================
  Future<void> fetchParentAttendance(String studentId) async {
    reportIsLoading(true);
    try {
      String formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate.value);

      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-attendance',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'date': formattedDate,
          'student_id': studentId,
        },
      );
      studentAttendance.value = StudentAttendanceModel.fromJson(response);
    } catch (e) {
      reportErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      reportIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT ATTENDANCE
  // ===============================
  Future<void> fetchParentAttendanceReport(String studentId, String classId) async {
    reportIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-class-attendance',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'date': '$selectedDate',
          'student_id': studentId,
          'class_id': classId,
          'report': '$reportType',
        },
      );
      studentAttendanceReport.value = StudentAttendanceReportModel.fromJson(response);
    } catch (e) {
      reportErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      reportIsLoading(false);
    }
  }
}
