import 'package:beltei_is_app/models/elearning/subject/subject_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';

import 'package:get/get.dart';

class SubjectController extends GetxController {
  Rx<SubjectModel> subjectList = SubjectModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchSubject(
    final int gradeLevelId,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'subjects?grade_level_id=$gradeLevelId',
        method: Method.get,
      );

      subjectList.value = SubjectModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
