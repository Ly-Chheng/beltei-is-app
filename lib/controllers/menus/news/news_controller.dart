import 'package:beltei_is_app/models/menus/news/count_view_model.dart';
import 'package:beltei_is_app/models/menus/news/new_detail_model.dart';
import 'package:beltei_is_app/models/menus/news/news_categories_model.dart';
import 'package:beltei_is_app/models/menus/news/news_model.dart';
import 'package:beltei_is_app/models/more/change_language_view_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

class NewsController extends GetxController {
  // Model with GetX
  Rx<NewsCategoryModel> newCategoriesList = NewsCategoryModel().obs;
  final Map<String, NewsCategoryModel> _newCategoriesCache = {};
  var newsCateIsLoading = false.obs;
  var newsCateErrorMessage = ''.obs;

  Rx<NewsModel> newsList = NewsModel().obs;
  final Map<String, NewsModel> _newsCache = {};
  var newsIsLoading = false.obs;
  var newsErrorMessage = ''.obs;

  Rx<NewsDetailModel> newsDetail = NewsDetailModel().obs;
  final Map<String, NewsDetailModel> _newsDetailCache = {};
  var newsDetailIsLoading = false.obs;
  var newsDetailErrorMessage = ''.obs;

  Rx<CountViewNewsModel> countViewNews = CountViewNewsModel().obs;
  var countViewNewsIsLoading = false.obs;
  var countViewNewsErrorMessage = ''.obs;

  Rx<NewsModel> searchNewsList = NewsModel().obs;
  var searchNewsIsLoading = false.obs;
  var searchNewsErrorMessage = ''.obs;

  RxInt page = 10.obs;
  RxInt searchPage = 10.obs;
  // Variables with GetX
  RxInt selectedCategoryId = 0.obs;
  RxString selectCateLanguage = 'kh'.obs;
  RxString selectCateSearchLanguage = 'kh'.obs;
  RxBool isLoadingMore = false.obs;
  RxBool isRefresh = false.obs;

  final language = Get.put(ChangeLanguageController());

  // ---------------------
  // GET NEWS CATEGORIES
  // ----------------------
  Future<void> fetchNewsCategories() async {
    final lang = language.langKey();

    if (_newCategoriesCache.containsKey(lang)) {
      newCategoriesList.value = _newCategoriesCache[lang]!;
      final cateId = _newCategoriesCache[lang]!.data?.first.id ?? 0;
      final cateLang = _newCategoriesCache[lang]!.data?.first.acceptLanguage ?? 'kh';
      // call fetch news
      await fetchNews(cateId, page.value, cateLang);
      return;
    }

    newsCateIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/category',
        method: Method.get,
      );
      final model = NewsCategoryModel.fromJson(response);
      print(response);
      _newCategoriesCache[lang] = model;
      newCategoriesList.value = model;

      // call fetch news
      final cateId = model.data?.first.id ?? 0;
      final cateLang = model.data?.first.acceptLanguage ?? 'kh';
      await fetchNews(cateId, page.value, cateLang);
    } catch (e) {
      print(e);
      newsCateErrorMessage('something_went_wrong'.tr);
    } finally {
      newsCateIsLoading(false);
    }
  }

  // ----------
  // GET NEWS
  // ----------
  Future<void> fetchNews(final int categoriesId, final int page, final String? language, {bool forceRefresh = false}) async {
    final cacheKey = '${categoriesId}_$language';

    if (!forceRefresh && _newsCache.containsKey(cacheKey)) {
      newsList.value = _newsCache[cacheKey]!;
      await Future.delayed(const Duration(milliseconds: 200));
      isRefresh(false);
      return;
    }
    newsIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/news?categories_id=$categoriesId&pagination=$page',
        method: Method.get,
        language: language,
      );
      final model = NewsModel.fromJson(response);
      _newsCache[cacheKey] = model;
      newsList.value = model;
    } catch (e) {
      newsErrorMessage('something_went_wrong'.tr);
    } finally {
      newsIsLoading(false);
      isRefresh(false);
    }
  }

  // -----------------
  // GET NEWS DETAIL
  // -----------------
  Future<void> fetchNewsDetail(final int newsId, final String? language) async {
    final cacheKey = '${newsId}_$language';

    if (_newsDetailCache.containsKey(cacheKey)) {
      newsDetail.value = _newsDetailCache[cacheKey]!;
      return;
    }

    newsDetailIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/single-news?news_id=$newsId',
        method: Method.get,
        language: language,
      );
      final model = NewsDetailModel.fromJson(response);
      _newsDetailCache[cacheKey] = model;
      newsDetail.value = model;
    } catch (e) {
      newsDetailErrorMessage('something_went_wrong'.tr);
    } finally {
      newsDetailIsLoading(false);
    }
  }

  // --------------------
  // POST COUNT VIEW NEWS
  // --------------------
  Future<void> handleCountViewNews(
    final int newsId,
  ) async {
    countViewNewsIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/view?id=$newsId',
        method: Method.get,
      );
      countViewNews.value = CountViewNewsModel.fromJson(response);
      countViewNewsIsLoading(false);
    } catch (e) {
      countViewNewsIsLoading(true);
    }
  }

  // ------------------
  // GET SEARCH NEWS
  // ------------------
  Future<void> fetchSearchNews(
    final String txtSearch,
    final int categoriesId,
    final String? language,
    final DateTime? startDate,
    final DateTime? endDate,
    final int page,
  ) async {
    searchNewsIsLoading(true);
    final Map<String, dynamic> queryParameters = {
      if (txtSearch.isNotEmpty) 'title': txtSearch,
      if (categoriesId != 0) 'categories_id': categoriesId.toString(),
      if (startDate != null) 'start_date': DateFormat('yyyy-MM-dd').format(startDate),
      if (endDate != null) 'end_date': DateFormat('yyyy-MM-dd').format(endDate),
      'pagination': page.toString(),
    };

    try {
      final response = await BaseApiService().requests(
        endpoint: 'info/search-news',
        method: Method.get,
        query: queryParameters,
        language: language,
      );

      searchNewsList.value = NewsModel.fromJson(response);
      searchNewsIsLoading(false);
    } catch (e) {
      searchNewsIsLoading(true);
    } finally {
      isRefresh(false);
      searchNewsIsLoading(false);
    }
  }
}

/// --------------------------------------------------------
/// NEWS CHECK READ CONTROLLER
class NewsCheckReadController extends GetxController {
  final _newsController = Get.put(NewsController());
  RxSet<int> readIds = <int>{}.obs;

  void loadReadIds() {
    final storage = GetStorage();
    List<dynamic> stored = storage.read('read_news') ?? [];
    readIds.assignAll(stored.map((e) => int.parse(e.toString())).toSet());
  }

  void markAsRead(int id) {
    readIds.add(id);
    final storage = GetStorage();
    storage.write('read_news', readIds.toList());
  }

  void markAllAsRead(List<int> allNotificationIds) {
    readIds.addAll(allNotificationIds);
    final storage = GetStorage();
    storage.write('read_news', readIds.toList());
  }

  bool isRead(int id) {
    return readIds.contains(id);
  }

  int get unreadCount {
    final all = _newsController.newsList.value.data;
    if (all == null) return 0;
    return all.where((n) => !isRead(n.newsId!)).length;
  }

  @override
  void onInit() {
    super.onInit();
    loadReadIds();
  }
}
