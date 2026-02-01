import 'package:beltei_is_app/models/menus/history_location/campuses_detail_model.dart';
import 'package:beltei_is_app/models/menus/history_location/campuses_model.dart';
import 'package:beltei_is_app/models/menus/history_location/iso_award_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';

class HistoryLocationController extends GetxController {
  RxInt page = 10.obs;

  Rx<CampuseseModel> campusesList = CampuseseModel().obs;
  final Map<String, CampuseseModel> _cacheCampusList = {};

  Rx<CampusesDetailModel> campusesDetail = CampusesDetailModel().obs;
  final Map<String, Map<String, CampusesDetailModel>> _campusDetailCache = {};

  Rx<ISOAwardModel> isoAward = ISOAwardModel().obs;
  final Map<String, Map<String, ISOAwardModel>> _isoAwardCache = {};

  final language = Get.put(ChangeLanguageController());

  // Variables with GetX
  var campusesIsLoading = false.obs;
  var campusesErrorMessage = ''.obs;

  var campusesDetailIsLoading = false.obs;
  var campusesDetailErrorMessage = ''.obs;

  var isoAwardIsLoading = false.obs;
  var isoAwardErrorMessage = ''.obs;

  /// -------------
  /// GET CAMPUSES
  /// -------------
  Future<void> fetchCampuses(final int pagination, {bool forceRefresh = false, bool isLoadMore = false}) async {
    final lang = language.langKey();
    if (!forceRefresh && _cacheCampusList.containsKey(lang)) {
      campusesList.value = _cacheCampusList[lang]!;
      return;
    }

    campusesIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/school_history?pagination=$pagination',
        method: Method.get,
      );

      final model = CampuseseModel.fromJson(response);
      _cacheCampusList[lang] = model;
      campusesList.value = model;
    } catch (e) {
      campusesErrorMessage('something_went_wrong'.tr);
    } finally {
      campusesIsLoading(false);
    }
  }

  // -------------------
  // GET CAMPUSES DETAIL
  // -------------------
  Future<void> fetchCampusesDetail(final int campusId, {bool forceRefresh = false}) async {
    final lang = language.langKey();
    final cacheKey = 'campuseDetail_$campusId';

    if (!_campusDetailCache.containsKey(cacheKey)) {
      _campusDetailCache[cacheKey] = {};
    }

    if (!forceRefresh && _campusDetailCache[cacheKey]!.containsKey(lang)) {
      campusesDetail.value = _campusDetailCache[cacheKey]![lang]!;
      return;
    }

    campusesDetailIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/campus?id=$campusId',
        method: Method.get,
      );
      print(response);
      final model = CampusesDetailModel.fromJson(response);
      _campusDetailCache[cacheKey]![lang] = model;
      campusesDetail.value = model;
    } catch (e) {
      campusesDetailErrorMessage('something_went_wrong'.tr);
    } finally {
      campusesDetailIsLoading(false);
    }
  }

  // -------------------
  // GET AWARD DETAIL
  // -------------------
  Future<void> fetchIsoAward(final int categoryId, {bool forceRefresh = false}) async {
    final lang = language.langKey();
    final cacheKey = 'awaidDetail_$categoryId';

    if (!_isoAwardCache.containsKey(cacheKey)) {
      _isoAwardCache[cacheKey] = {};
    }

    if (!forceRefresh && _isoAwardCache[cacheKey]!.containsKey(lang)) {
      isoAward.value = _isoAwardCache[cacheKey]![lang]!;
      return;
    }

    isoAwardIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/award?category=$categoryId',
        method: Method.get,
      );

      final model = ISOAwardModel.fromJson(response);
      _isoAwardCache[cacheKey]![lang] = model;
      isoAward.value = model;
    } catch (e) {
      isoAwardErrorMessage('something_went_wrong'.tr);
    } finally {
      isoAwardIsLoading(false);
    }
  }
}
