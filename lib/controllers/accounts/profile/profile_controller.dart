import 'package:beltei_is_app/models/accounts/profile/parent_profile_model.dart';
import 'package:beltei_is_app/models/accounts/profile/student_profile_model.dart';
import 'package:beltei_is_app/models/accounts/profile/student_profile_sms_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  Rx<StudentProfileModel> studentProfile = StudentProfileModel().obs;
  Rx<StudentProfileSMSModel> studentProfileSMS = StudentProfileSMSModel().obs;
  Rx<ParentProfileModel> parentProfileSMS = ParentProfileModel().obs;

  final String deviceId = GetStorage().read('deviceId') ?? '';
  final int accountId = int.parse(GetStorage().read('accountId') ?? '0');

  var stuIsLoading = false.obs;
  var stuErrorMessage = ''.obs;

  var stuSMSIsLoading = false.obs;
  var stuSMSErrorMessage = ''.obs;

  var parIsLoading = false.obs;
  var parErrorMessage = ''.obs;

  // ===============================
  // GET STUDENT PROFILE
  // ===============================
  Future<void> fetchStudentProfile() async {
    stuIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/get-student',
        method: Method.get,
        query: {
          'device_id': deviceId.toString(),
          'account': accountId.toString(),
        },
      );
      studentProfile.value = StudentProfileModel.fromJson(response);
    } catch (e) {
      stuErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      stuIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT PROFILE (SMS)
  // ===============================
  Future<void> fetchStudentProfileSMS() async {
    stuSMSIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-profile',
        baseUrl: BaseUrl.student,
        method: Method.get,
      );
      studentProfileSMS.value = StudentProfileSMSModel.fromJson(response);
      if (studentProfileSMS.value.code == 200) {
        final studentId = studentProfileSMS.value.data?.studentId;
        GetStorage().write('studentId', studentId);
      }
    } catch (e) {
      stuSMSErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      stuSMSIsLoading(false);
    }
  }

  // ===============================
  // GET PARENT PROFILE (SMS)
  // ===============================
  Future<void> fetchParentProfileSMS() async {
    parIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-profile',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );
      parentProfileSMS.value = ParentProfileModel.fromJson(response);
    } catch (e) {
      parErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      parIsLoading(false);
    }
  }
}
