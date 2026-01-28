import 'package:beltei_is_app/controllers/menus/news/news_controller.dart';
import 'package:beltei_is_app/models/menus/news/news_model.dart' hide Data;
import 'package:beltei_is_app/screens/menus/news/news_detail_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_screen.dart';
import 'package:beltei_is_app/screens/menus/news/widget/news_card.dart';
import 'package:beltei_is_app/models/menus/news/news_categories_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SearchNewsScreen extends StatefulWidget {
  final List<Data> newsCategories;
  const SearchNewsScreen({super.key, required this.newsCategories});

  @override
  State<SearchNewsScreen> createState() => _SearchNewsScreenState();
}

class _SearchNewsScreenState extends State<SearchNewsScreen> {
  final newsController = Get.put(NewsController());

  final newSearchValue = TextEditingController();
  var fromDate = Rx<DateTime?>(null);
  var toDate = Rx<DateTime?>(null);

  RxInt selectedCategoryId = 0.obs;
  RxString selectCateLanguage = ''.obs;
  RxBool isClear = false.obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;

  Future<void> fetchSearchNews() async {
    await newsController.fetchSearchNews(
      newSearchValue.text,
      selectedCategoryId.value,
      selectCateLanguage.value,
      fromDate.value,
      toDate.value,
      newsController.page.value,
    );
  }

  @override
  void dispose() {
    selectedCategoryId.value = 0;
    selectCateLanguage.value = '';
    fromDate.value = null;
    toDate.value = null;
    newSearchValue.dispose();
    newsController.searchNewsList.value = NewsModel.fromJson({});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR
        appBar: customAppBar(
          title: 'news'.tr,
          context: context,
        ),

        // BODY SECTION
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SEARCH FILTER APP BAR
            Container(
              decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                boxShadow: [
                  BoxShadow(
                    color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                    offset: Offset(2, 2),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SEARCH BAR
                    Container(
                      decoration: BoxDecoration(
                        color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().lightDisableColor.withOpacity(.5),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().primaryColor.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                                  child: Icon(
                                    Icons.search,
                                    size: 24,
                                    color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    child: TextField(
                                      controller: newSearchValue,
                                      onChanged: (value) {
                                        fetchSearchNews();
                                        if (value.isEmpty) {
                                          isClear.value = false;
                                        } else {
                                          isClear.value = true;
                                        }
                                      },
                                      cursorColor: Get.isDarkMode ? AppColor().lightActive : AppColor().primaryColor,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.all(8),
                                        hintText: 'search_news_hint_msg'.tr,
                                        hintStyle: TextStyle(
                                          fontFamily: AppFontStyle().fontRegular,
                                          fontSize: AppFontSize(context).normalTextSize,
                                          color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.6) : AppColor().secondaryText,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(100.0),
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 1.0,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(100.0),
                                          borderSide: BorderSide(
                                            color: Colors.transparent,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: AppFontStyle().fontRegular,
                                        color: AppTheme().textTheme,
                                      ),
                                      maxLines: 1, // Allows the TextField to grow
                                      minLines: 1, // Starts with one line
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Obx(() {
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                isClear.value == false
                                    ? SizedBox()
                                    : Padding(
                                        padding: const EdgeInsets.only(right: 8.0),
                                        child: GestureDetector(
                                          onTap: () => {
                                            isClear.value = false,
                                            setState(() {
                                              newSearchValue.clear();
                                            }),
                                            fetchSearchNews(),
                                          },
                                          child: Icon(
                                            Icons.cancel,
                                            color: AppColor().secondaryText.withOpacity(.7),
                                          ),
                                        ),
                                      ),
                              ],
                            );
                          })
                        ],
                      ),
                    ),
                    SizedBox(height: 10),

                    // DATE PICKER
                    Row(
                      children: [
                        // Select date
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              final now = DateTime.now();
                              final firstDate = DateTime(2020, 1, 1);
                              final lastDate = DateTime(now.year, 12, 31);
                              final pickedDate = await showDatePicker(
                                context: context,
                                initialDate: fromDate.value ?? DateTime.now(),
                                firstDate: firstDate,
                                lastDate: lastDate,
                                builder: (context, child) {
                                  return Theme(
                                    data: ThemeData(
                                      colorScheme: ColorScheme.light(
                                        primary: Colors.blue,
                                        onPrimary: AppTheme().textTheme,
                                        surface: AppTheme().cardTheme,
                                        onSurface: AppTheme().textTheme,
                                      ),
                                      dividerColor: AppTheme().borderTheme,
                                      fontFamily: AppFontStyle().fontMedium,
                                      textButtonTheme: TextButtonThemeData(
                                        style: TextButton.styleFrom(
                                          foregroundColor: Colors.blue,
                                        ),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (pickedDate != null) {
                                fromDate.value = pickedDate;
                                fetchSearchNews();
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().lightDisableColor.withOpacity(.5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().primaryColor.withOpacity(0.1),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Obx(() {
                                    return fromDate.value != null
                                        ? GestureDetector(
                                            onTap: () {
                                              fromDate.value = null;
                                              fetchSearchNews();
                                            },
                                            child: Icon(
                                              Icons.cancel,
                                              color: AppColor().dangerColor,
                                            ))
                                        : Icon(
                                            Icons.calendar_month_outlined,
                                            color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                          );
                                  }),
                                  SizedBox(width: 8),
                                  // Wrap only the Text widget that depends on fromDate.value
                                  Obx(() => Flexible(
                                        child: Text(
                                          fromDate.value == null ? 'from_date'.tr : DateFormat('yyyy-MM-dd').format(fromDate.value!),
                                          style: TextStyle(
                                            fontFamily: AppFontStyle().fontRegular,
                                            fontSize: AppFontSize(context).normalTextSize,
                                            color: fromDate.value == null ? AppColor().secondaryText : AppTheme().textTheme,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      )),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),

                        // to date
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              final now = DateTime.now();
                              final firstDate = DateTime(2020, 1, 1);
                              final lastDate = DateTime(now.year, 12, 31);
                              final pickedDate = await showDatePicker(
                                context: context,
                                initialDate: toDate.value ?? DateTime.now(),
                                firstDate: firstDate,
                                lastDate: lastDate,
                                builder: (context, child) {
                                  return Theme(
                                    data: ThemeData(
                                      colorScheme: ColorScheme.light(
                                        primary: Colors.blue,
                                        onPrimary: AppTheme().textTheme,
                                        surface: AppTheme().cardTheme,
                                        onSurface: AppTheme().textTheme,
                                      ),
                                      dividerColor: AppTheme().borderTheme,
                                      fontFamily: AppFontStyle().fontMedium,
                                      textButtonTheme: TextButtonThemeData(
                                        style: TextButton.styleFrom(
                                          foregroundColor: Colors.blue,
                                        ),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );
                              if (pickedDate != null) {
                                toDate.value = pickedDate;
                                fetchSearchNews();
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().lightDisableColor.withOpacity(.5),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().primaryColor.withOpacity(0.1),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Obx(() {
                                    return toDate.value != null
                                        ? GestureDetector(
                                            onTap: () {
                                              toDate.value = null;
                                              fetchSearchNews();
                                            },
                                            child: Icon(
                                              Icons.cancel,
                                              color: AppColor().dangerColor,
                                            ))
                                        : Icon(
                                            Icons.calendar_month_outlined,
                                            color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                                          );
                                  }),
                                  SizedBox(width: 8),
                                  // Wrap only the Text widget that depends on toDate.value
                                  Obx(
                                    () => Flexible(
                                      child: Text(
                                        toDate.value == null ? 'to_date'.tr : DateFormat('yyyy-MM-dd').format(toDate.value!),
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontRegular,
                                          fontSize: AppFontSize(context).normalTextSize,
                                          color: toDate.value == null ? AppColor().secondaryText : AppTheme().textTheme,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    // CATEGORIES TAB SECTION
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Obx(() {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: widget.newsCategories.map((newsCate) {
                            final newCateid = newsCate.id ?? 1;
                            final newsLang = newsCate.acceptLanguage ?? Get.locale?.languageCode ?? '';
                            final isSelected = selectedCategoryId.value == newCateid;

                            return GestureDetector(
                              onTap: () {
                                if (!isSelected) {
                                  selectedCategoryId.value = newCateid;
                                  selectCateLanguage.value = newsLang;
                                  newsController.selectCateSearchLanguage.value = newsLang;
                                  newsController.isRefresh.value = true;
                                  isLoadingMore.value = false;
                                  fetchSearchNews();
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: isSelected ? AppColor().primaryColor : AppColor().primaryColor.withOpacity(.1),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      newsCate.title ?? '',
                                      style: TextStyle(
                                        fontFamily: isSelected ? AppFontStyle().fontMedium : AppFontStyle().fontRegular,
                                        fontSize: AppFontSize(context).normalTextSize,
                                        color: isSelected ? AppColor().lightCard : AppColor().primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }),
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ),
            ),
            SizedBox(height: 5),

            // SEARCH RESULTS LABEL
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12),
              child: Text(
                'search_results'.tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(context).subTitleSize,
                  color: AppTheme().textTheme,
                ),
              ),
            ),

            // NEWS LIST SECTION
            Obx(() {
              final controller = newsController;
              final data = newsController.searchNewsList.value.data;
              final statusCode = newsController.searchNewsList.value.code;
              final totalPage = newsController.searchNewsList.value.total;
              final isRefresh = newsController.isRefresh.value;
              if (isRefresh) {
                return Expanded(child: newsListLoading(10, context));
              } else if (data == null) {
                return Expanded(child: noDataWidget(context));
              } else if (statusCode != 200) {
                return Expanded(child: noDataWidget(context));
              }

              // return if success
              return Expanded(
                child: RefreshIndicator(
                  onRefresh: fetchSearchNews, // function
                  backgroundColor: AppColor().primaryColor,
                  color: AppColor().lightCard,
                  strokeWidth: 3,
                  child: NotificationListener<ScrollEndNotification>(
                    onNotification: (notification) {
                      if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                        if (controller.searchPage.value >= int.parse(totalPage.toString())) {
                          isLoadingMore.value = false;
                        } else {
                          isLoadingMore.value = true;
                          controller.page.value += 10;
                        }
                        fetchSearchNews();
                        if (controller.page.value >= int.parse(totalPage.toString())) return false;
                      }
                      return false;
                    },
                    child: ListView(children: [
                      ...data.map((item) {
                        return NewsItemWidget(
                          newsId: item.newsId!,
                          pdfFile: item.pdf ?? '',
                          categoriesName: item.categoriesName ?? '',
                          title: item.title ?? '',
                          createdAt: item.createdAt ?? '',
                          views: item.views ?? '',
                          read: true,
                          imageUrl: item.images ?? '',
                          isVideo: item.isVideo ?? 0,
                          isSearch: true,
                          onPressed: () {
                            Get.to(() => NewDetailScreen(
                                  newsId: item.newsId!,
                                  pdfFile: item.pdf,
                                  language: selectCateLanguage.value,
                                  isSearch: true,
                                ))?.then((_) async {
                              await newsController.handleCountViewNews(item.newsId!);
                              fetchSearchNews();
                            });
                          },
                        );
                      }),
                      if (isLoadingMore.value) newsListLoading(2, context),
                    ]),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
