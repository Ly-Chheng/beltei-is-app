import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/others/student_classroom_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StudentClassroomController extends GetxController {
  Rx<StudentClassroomModel> studentClass = StudentClassroomModel().obs;
  final studentIds = GetStorage().read('studentId');

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  RxInt selectIndexDay = 0.obs;
  RxInt classId = 0.obs;

  // ===============================
  // GET STUDENT CLASSROOM
  // ===============================
  Future<void> fetchStudentClassRoom(String studentId) async {
    isLoading(true);

    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-student-class',
        baseUrl: BaseUrl.parent,
        method: Method.get,
        query: {
          'student_id': studentId,
        },
      );
      studentClass.value = StudentClassroomModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    final globalCon = Get.put(GlobalController());
    fetchStudentClassRoom(globalCon.studentId.value.isNotEmpty ? globalCon.studentId.value : studentIds);
    super.onInit();
  }
}
