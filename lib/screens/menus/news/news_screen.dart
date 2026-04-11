import 'package:beltei_is_app/controllers/menus/news/news_controller.dart';
import 'package:beltei_is_app/screens/menus/news/news_detail_screen.dart';
import 'package:beltei_is_app/screens/menus/news/search_news_screen.dart';
import 'package:beltei_is_app/screens/menus/news/widget/news_card.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final newsController = Get.put(NewsController());
  final newsCheckReadCons = Get.put(NewsCheckReadController());
  final scrollController = ScrollController();

  @override
  void initState() {
    Get.find<NewsController>().fetchNewsCategories().then((_) {
      newsController.selectedCategoryId.value = newsController.newCategoriesList.value.data![0].id ?? 1;
      newsController.selectCateLanguage.value = newsController.newCategoriesList.value.data![0].acceptLanguage ?? '';
    });
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    newsController.fetchNews(newsController.selectedCategoryId.value, newsController.page.value, newsController.selectCateLanguage.value, forceRefresh: true);
  }

  @override
  void dispose() {
    newsController.selectedCategoryId.value = newsController.newCategoriesList.value.data![0].id ?? 1;
    newsController.selectCateLanguage.value = newsController.newCategoriesList.value.data![0].acceptLanguage ?? '';
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) async {
        newsController.selectedCategoryId.value = newsController.newCategoriesList.value.data![0].id ?? 1;
        newsController.selectCateLanguage.value = newsController.newCategoriesList.value.data![0].acceptLanguage ?? '';
        await newsController.fetchNews(newsController.selectedCategoryId.value, newsController.page.value, newsController.selectCateLanguage.value, forceRefresh: true);
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR
        appBar: customAppBar(
          title: 'news'.tr,
          context: context,
          actions: [
            // Search News
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: GestureDetector(
                onTap: () => Get.to(() => SearchNewsScreen(newsCategories: newsController.newCategoriesList.value.data ?? [])),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColor().lightCard.withOpacity(0.2),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.search, color: AppColor().lightCard),
                    ],
                  ),
                ),
              ),
            ),
            // MARK ALL AS READ
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    constraints: BoxConstraints(maxWidth: double.infinity),
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            color: AppTheme().cardTheme,
                          ),
                          child: SafeArea(
                            child: GestureDetector(
                              onTap: () {
                                final ids = newsController.newsList.value.data!.map((n) => n.newsId!).toList();
                                newsCheckReadCons.markAllAsRead(ids);
                                Get.back();
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  backgroundColor: AppColor().successColor,
                                  content: Row(
                                    children: [
                                      Icon(Icons.notifications, color: AppColor().lightCard),
                                      SizedBox(width: 20),
                                      Expanded(
                                        child: Text(
                                          'news_mark_msg'.tr,
                                          style: TextStyle(
                                            fontSize: AppFontSize(context).normalTextSize,
                                            fontFamily: AppFontStyle().fontMedium,
                                            color: AppColor().lightCard,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  duration: Duration(seconds: 3),
                                ));
                                // Get.snackbar('Success', 'Notification marked as read', backgroundColor: AppTheme().cardTheme);
                              },
                              child: Container(
                                color: AppTheme().cardTheme,
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(Icons.mark_email_read_rounded, color: AppColor().primaryColor),
                                    SizedBox(width: 10),
                                    Text(
                                      'mark_all_as_read'.tr,
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontMedium,
                                        fontSize: AppFontSize(context).normalTextSize,
                                        color: AppColor().primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColor().lightCard.withOpacity(0.2),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.mark_email_read, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        // BODY SECTION
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ----------------------
            /// BOOKLET SECTION
            /// ----------------------
            _bookletSection(context),
            SizedBox(height: 8),

            /// ----------------------
            /// CATEGORIES TAB SECTION
            /// ----------------------
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              height: isTablet ? 70 : 60,
              color: AppTheme().cardTheme,
              child: Obx(() {
                final data = newsController.newCategoriesList.value.data;
                final statusCode = newsController.newCategoriesList.value.code;

                if (data == null) return SingleChildScrollView(scrollDirection: Axis.horizontal, child: newCategoryLoading());
                if (statusCode == 404) return SizedBox.shrink();

                return ListView(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  children: data.map((newsCate) {
                    final newsCateId = newsCate.id ?? 1;
                    final isSelected = newsController.selectedCategoryId.value == newsCateId;

                    Widget categoryItem = GestureDetector(
                      onTap: () async {
                        if (!isSelected) {
                          newsController.isRefresh.value = true;
                          newsController.selectedCategoryId.value = newsCateId;
                          newsController.selectCateLanguage.value = newsCate.acceptLanguage ?? Get.locale?.languageCode ?? '';
                          await newsController.fetchNews(
                            newsController.selectedCategoryId.value,
                            newsController.page.value,
                            newsController.selectCateLanguage.value,
                          );
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: isTablet ? MediaQuery.of(context).size.width / data.length + 10 : null, // full width for tablet
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: isSelected ? AppColor().primaryColor : AppColor().primaryColor.withOpacity(.1),
                        ),
                        child: Text(
                          newsCate.title ?? '',
                          style: TextStyle(
                            fontFamily: isSelected ? AppFontStyle().fontMedium : AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: isSelected ? AppColor().lightCard : AppColor().primaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    );

                    return categoryItem;
                  }).toList(),
                );
              }),
            ),
            SizedBox(height: 8),

            // NEWS LIST SECTION
            Obx(() {
              final data = newsController.newsList.value.data;
              final statusCode = newsController.newsList.value.code;
              final isRefresh = newsController.isRefresh.value;
              final totalPage = newsController.newsList.value.total;

              if (statusCode == 404) return Expanded(child: noDataWidget(context));
              if (data == null || isRefresh) {
                return Expanded(
                  child: ListView(
                    children: [newsListLoading(10, context)],
                  ),
                );
              }
              // return if success
              return Expanded(
                child: RefreshIndicator(
                  onRefresh: _refresh,
                  backgroundColor: AppColor().primaryColor,
                  color: AppColor().lightCard,
                  strokeWidth: 3,
                  child: NotificationListener<ScrollEndNotification>(
                    onNotification: (notification) {
                      if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                        if (newsController.page.value >= int.parse(totalPage.toString())) {
                          newsController.isLoadingMore.value = false;
                        } else {
                          newsController.isLoadingMore.value = true;
                          newsController.page.value += 10;
                        }
                        newsController.fetchNews(newsController.selectedCategoryId.value, newsController.page.value, newsController.selectCateLanguage.value, forceRefresh: true);
                        if (newsController.page.value >= int.parse(totalPage.toString())) return false;
                      }
                      return false;
                    },
                    child: ListView(
                      children: [
                        ...data.map((item) {
                          final read = newsCheckReadCons.isRead(item.newsId!);
                          return NewsItemWidget(
                            newsId: item.newsId!,
                            pdfFile: item.pdf ?? '',
                            categoriesName: item.categoriesName ?? '',
                            title: item.title ?? '',
                            createdAt: item.createdAt ?? '',
                            views: item.views ?? '',
                            read: read,
                            imageUrl: item.images ?? '',
                            isVideo: item.isVideo ?? 0,
                            isSearch: false,
                            onPressed: () {
                              newsCheckReadCons.markAsRead(item.newsId!);
                              Get.to(() => NewDetailScreen(
                                    newsId: item.newsId!,
                                    pdfFile: item.pdf,
                                    language: newsController.selectCateLanguage.value,
                                  ))?.then((_) async {
                                await newsController.handleCountViewNews(item.newsId!);
                                await newsController.fetchNews(newsController.selectedCategoryId.value, newsController.page.value, newsController.selectCateLanguage.value, forceRefresh: true);
                              });
                            },
                          );
                        }),
                        if (newsController.isLoadingMore.value) newsListLoading(2, context),
                      ],
                    ),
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

// ------------------------------ WIDGETS FOR BOOKLET SECTION ------------------------------
Widget _bookletSection(BuildContext context) {
  final isTablet = context.isTablet;
  return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: AppTheme().cardTheme,
      child: Row(
        children: [
          // BOOKLET
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: customImageView(imageUrl: 'https://videos.beltei.org/booklet/bis_booklet.jpg', width: isTablet ? 120 : 80, fit: BoxFit.fill),
          ),
          SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'beltei_international_school'.tr,
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontMedium,
                    fontSize: AppFontSize(context).descriptionLargeSize,
                    color: AppTheme().textTheme,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'booklet'.tr,
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontRegular,
                    fontSize: AppFontSize(context).subNormalSize,
                    color: AppColor().secondaryText,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.to(() => NewDetailScreen(
                              newsId: 0,
                              language: '',
                            ));
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppColor().primaryColor, width: 1),
                        ),
                        child: Text(
                          'read_more'.tr,
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).subNormalSize,
                            color: AppColor().primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ));
}

// ------------------------------ WIDGETS FOR LOADING ------------------------------
// NEWS CATEGORIES
Widget newCategoryLoading() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0),
    child: Row(
      children: List.generate(4, (index) {
        return Container(
          margin: const EdgeInsets.only(right: 10),
          child: shimmerLoadingWidget(
            width: index % 2 == 0 ? 120 : 140,
            height: 48,
          ),
        );
      }),
    ),
  );
}

// NEWS LIST
Widget newsListLoading(int numCard, BuildContext context) {
  final isTablet = context.isTablet;
  return SingleChildScrollView(
    physics: const NeverScrollableScrollPhysics(),
    padding: EdgeInsets.all(10),
    child: ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: numCard,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          margin: EdgeInsets.only(bottom: 3),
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
          child: Row(
            children: [
              shimmerLoadingWidget(
                width: isTablet ? 185 : 120,
                height: isTablet ? 125 : 80,
                borderRadius: 5,
                color: AppTheme().disableTheme,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerLoadingWidget(
                      width: double.infinity,
                      height: 16,
                      color: AppTheme().disableTheme,
                    ),
                    SizedBox(height: 5),
                    shimmerLoadingWidget(
                      width: 150,
                      height: 16,
                      color: AppTheme().disableTheme,
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        shimmerLoadingWidget(
                          width: 100,
                          height: 12,
                          color: AppTheme().disableTheme,
                        ),
                        shimmerLoadingWidget(
                          width: 50,
                          height: 12,
                          color: AppTheme().disableTheme,
                        )
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    ),
  );
}
