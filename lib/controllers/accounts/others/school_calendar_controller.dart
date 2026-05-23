import 'package:beltei_is_app/models/accounts/others/school_calendar_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SchoolCalendarController extends GetxController {
  Rx<SchoolCalendarModel> schoolCalendar = SchoolCalendarModel().obs;
  final studentId = GetStorage().read('studentId') ?? '';

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  RxInt selectIndexDay = 0.obs;
  RxInt classId = 0.obs;

  RxInt year = 0.obs;
  RxInt month = 0.obs;

  // ===============================
  // GET STUDENT CLASSROOM
  // ===============================
  Future<void> fetchSchoolCalendar() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'home/canledars',
        baseUrl: BaseUrl.student,
        method: Method.get,
        query:{
          'year': year.toString(),
          'month': month.toString(),
        }
      );

      schoolCalendar.value = SchoolCalendarModel.fromJson(response);
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

}
