import 'package:beltei_is_app/models/menus/job_opportunity/job_opportunitiy_model.dart';
import 'package:beltei_is_app/models/menus/job_opportunity/job_opportunity_detail_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class JobOpportunitiyController extends GetxController {
  // Model with GetX
  Rx<JobOpportunityModel> jobOpportunityList = JobOpportunityModel().obs;
  Rx<JobOpportunityDetailModel> jobOpportunityDetail = JobOpportunityDetailModel().obs;

  final Map<String, JobOpportunityModel> cacheCareerList = {};
  final Map<String, Map<String, JobOpportunityDetailModel>> cacheCareerDetail = {};
  final language = Get.put(ChangeLanguageController());

  // Variables with GetX
  var jobOpportunityIsLoading = false.obs;
  var jobOpportunityErrorMessage = ''.obs;

  var jobOpportunityDetailIsLoading = false.obs;
  var jobOpportunityDetailErrorMessage = ''.obs;

  // ------------------ GET JOB OPPORTUNITY ----------------------
  Future<void> fetchJobOpportunity({bool forceRefresh = false}) async {
    final lang = language.langKey();

    if (cacheCareerList.containsKey(lang)) {
      jobOpportunityList.value = cacheCareerList[lang]!;
      return;
    }
    jobOpportunityIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/career',
        method: Method.get,
      );
      final model = JobOpportunityModel.fromJson(response);
      cacheCareerList[lang] = model;
      jobOpportunityList.value = model;
    } catch (e) {
      jobOpportunityErrorMessage('something_went_wrong'.tr);
    } finally {
      jobOpportunityIsLoading(false);
    }
  }

  // ------------------ GET JOB OPPORTUNITY DETAIL ----------------------
  Future<void> fetchJobOpportunityDetail(final int jobOpportunityId, {bool forceRefresh = false}) async {
    final lang = language.langKey();
    final cacheKey = 'careerDetail_$jobOpportunityId';

    if (!cacheCareerDetail.containsKey(cacheKey)) {
      cacheCareerDetail[cacheKey] = {};
    }

    if (!forceRefresh && cacheCareerDetail[cacheKey]!.containsKey(lang)) {
      jobOpportunityDetail.value = cacheCareerDetail[cacheKey]![lang]!;
      return;
    }
    jobOpportunityDetailIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/single-career?career_id=$jobOpportunityId',
        method: Method.get,
      );
      final data = JobOpportunityDetailModel.fromJson(response);
      cacheCareerDetail[cacheKey]![lang] = data;
      jobOpportunityDetail.value = data;

    } catch (e) {
      jobOpportunityDetailErrorMessage('something_went_wrong'.tr);
    } finally {
      jobOpportunityDetailIsLoading(false);
    }
  }
}
