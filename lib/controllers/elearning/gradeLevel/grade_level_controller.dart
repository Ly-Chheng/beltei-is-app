import 'package:beltei_is_app/models/elearning/gradeLevel/grade_level_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class GradeLevelController extends GetxController {
  Rx<GradeLevelModel> subCategories = GradeLevelModel().obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchGradeLevel(
    final int mainprogramId,
  ) async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'grade-levels?main_program_id=$mainprogramId',
        method: Method.get,
      );
      subCategories.value = GradeLevelModel.fromJson(response);
      isLoading(false);
    } catch (e) {
      isLoading(true);
    }
  }
}
