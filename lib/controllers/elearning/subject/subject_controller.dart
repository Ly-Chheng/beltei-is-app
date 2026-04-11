import 'package:beltei_is_app/models/menus/elearning/subject/subject_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';

import 'package:get/get.dart';

class SubjectController extends GetxController {
  Rx<SubjectModel> subjectList = SubjectModel().obs;
  final Map<String, Map<String, SubjectModel>> _cacheSubject = {};
  final language = Get.put(ChangeLanguageController());
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> fetchSubject(final int gradeLevelId, {bool forceRefresh = false}) async {
    final lang = language.langKey();
    final cacheKey = 'subject_$gradeLevelId';
    
    subjectList.value = SubjectModel();
    errorMessage.value = '';

    if (!_cacheSubject.containsKey(cacheKey)) {
      _cacheSubject[cacheKey] = {};
    }

    if (!forceRefresh && _cacheSubject[cacheKey]!.containsKey(lang)) {
      subjectList.value = _cacheSubject[cacheKey]![lang]!;
      return;
    }

    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/subject?course_id=$gradeLevelId',
        method: Method.get,
      );
      final data = SubjectModel.fromJson(response);
      _cacheSubject[cacheKey]![lang] = data;
      subjectList.value = data;
    } catch (e) {
      errorMessage.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }
}
