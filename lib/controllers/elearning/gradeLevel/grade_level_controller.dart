import 'package:beltei_is_app/models/menus/elearning/gradeLevel/grade_level_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class GradeLevelController extends GetxController {
  Rx<GradeLevelModel> gradeLevelList = GradeLevelModel().obs;
  final Map<String, Map<String, GradeLevelModel>> _cacheGradeLevel = {};
  final language = Get.put(ChangeLanguageController());

  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchGradeLevel(final int mainprogramId, {bool forceRefresh = false}) async {
    final cacheKey = 'gradeLevel_$mainprogramId';
    final lang = language.langKey();

    gradeLevelList.value = GradeLevelModel();
    errorMessage.value = '';

    if (!_cacheGradeLevel.containsKey(cacheKey)) {
      _cacheGradeLevel[cacheKey] = {};
    }

    if (!forceRefresh && _cacheGradeLevel[cacheKey]!.containsKey(lang)) {
      gradeLevelList.value = _cacheGradeLevel[cacheKey]![lang]!;
      return;
    }

    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/course?mainprogram_id=$mainprogramId',
        method: Method.get,
      );

      final data = GradeLevelModel.fromJson(response);
      _cacheGradeLevel[cacheKey]![lang] = data;
      gradeLevelList.value = data;
    } catch (e) {
      errorMessage.value = 'Something went wrong';
    } finally {
      isLoading(false);
    }
  }
}
