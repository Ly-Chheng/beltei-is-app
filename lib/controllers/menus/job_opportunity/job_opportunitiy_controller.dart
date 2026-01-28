import 'package:beltei_is_app/models/menus/job_opportunity/job_opportunitiy_model.dart';
import 'package:beltei_is_app/models/menus/job_opportunity/job_opportunity_detail_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class JobOpportunitiyController extends GetxController {
  // Model with GetX
  Rx<JobOpportunityModel> jobOpportunityList = JobOpportunityModel().obs;
  Rx<JobOpportunityDetailModel> jobOpportunityDetail = JobOpportunityDetailModel().obs;

  // Variables with GetX
  var jobOpportunityIsLoading = false.obs;
  var jobOpportunityDetailIsLoading = false.obs;

  // ------------------ GET JOB OPPORTUNITY ----------------------
  Future<void> fetchJobOpportunity() async {
    jobOpportunityIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/career',
        method: Method.get,
      );

      jobOpportunityList.value = JobOpportunityModel.fromJson(response);
      jobOpportunityIsLoading(false);
    } catch (e) {
      jobOpportunityIsLoading(true);
    }
  }

  // ------------------ GET JOB OPPORTUNITY DETAIL ----------------------
  Future<void> fetchJobOpportunityDetail(
    final int jobOpportunityId,
  ) async {
    jobOpportunityDetailIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/single-career?career_id=$jobOpportunityId',
        method: Method.get,
      );
      jobOpportunityDetail.value = JobOpportunityDetailModel.fromJson(response);
      jobOpportunityDetailIsLoading(false);
    } catch (e) {
      jobOpportunityDetailIsLoading(true);
    }
  }
}
