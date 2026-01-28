import 'package:beltei_is_app/controllers/custom_controller.dart';
import 'package:beltei_is_app/controllers/my_learning/favorite/favorite_controller.dart';
import 'package:beltei_is_app/screens/elearning/lessons/lesson_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final favController = Get.put(FavoriteController());
  final _customController = Get.put(CustomController());

  @override
  void initState() {
    favController.fetchStudentFavorite(_customController.page.value, context);
    super.initState();
  }

  Future<void> handleRemoveFavorite(int subjectId, context) async {
    await favController.addStudentFavorite(subjectId, context);
    if (favController.addToFavorite.value.code == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColor().successColor,
          content: Row(
            children: [
              Icon(Icons.favorite, color: AppColor().lightCard),
              SizedBox(width: 20),
              Expanded(
                child: Text(
                  favController.addToFavorite.value.message ?? 'somethingWrong'.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 4),
        ),
      );
    }
    favController.fetchStudentFavorite(_customController.page.value, context);
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    favController.fetchStudentFavorite(_customController.page.value, context);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    var allFavoriteData = favController.studentFavorite;
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        //* Body Section
        body: Obx(() {
          if (allFavoriteData.value.code == 404) {
            return RefreshIndicator(
              onRefresh: _refresh,
              backgroundColor: AppColor().primaryColor,
              color: AppColor().lightCard,
              strokeWidth: 3,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            noDataWidget(context),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }
          final favoriteData = favController.studentFavorite.value.data;
          return NotificationListener<ScrollEndNotification>(
            onNotification: (notification) {
              if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                if (_customController.page.value >= int.parse(favController.studentFavorite.value.meta!.total.toString())) {
                  _customController.isLoadingMore.value = false;
                } else {
                  _customController.page.value += 16;
                  _customController.isLoadingMore.value = true;
                }
                favController.fetchStudentFavorite(_customController.page.value, context);
              }
              return false;
            },
            child: RefreshIndicator(
              onRefresh: _refresh,
              backgroundColor: AppColor().primaryColor,
              color: AppColor().lightCard,
              strokeWidth: 3,
              child: ListView(
                padding: EdgeInsets.all(isTablet ? 20 : 12),
                children: [
                  if (favoriteData == null)
                    shimmerFavoriteLoading(isTablet, _customController.isLoadingMore.value)
                  else
                    ...favoriteData.map((favorite) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _gradeLevelTitle(context, favorite.title ?? ''),
                          SizedBox(height: 15),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                if (favorite.courses == null)
                                  shimmerLoadingWidget(width: 160, height: 90, color: AppTheme().borderTheme)
                                else
                                  ...favorite.courses!.map((subject) {
                                    return GestureDetector(
                                      onTap: () async {
                                        Get.to(
                                          () => LessonScreen(
                                            courseTitle: subject.title ?? '',
                                            courseId: subject.id ?? 1,
                                            enrolled: favorite.paid ?? false,
                                            isFavorite: true,
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: 180,
                                        margin: EdgeInsets.only(right: 15, bottom: 20),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                ClipRRect(
                                                  borderRadius: BorderRadius.circular(10),
                                                  child: customImageView(
                                                    imageUrl: subject.image ?? '',
                                                    width: 180,
                                                    height: 105,
                                                    fit: BoxFit.fill, // use cover to avoid stretching
                                                  ),
                                                ),
                                                // Gradient overlay at the bottom
                                                Positioned(
                                                  bottom: 0,
                                                  left: 0,
                                                  right: 0,
                                                  height: 70, // height of gradient area
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.vertical(
                                                        bottom: Radius.circular(10), // match image border radius
                                                      ),
                                                      gradient: LinearGradient(
                                                        begin: Alignment.topCenter,
                                                        end: Alignment.bottomCenter,
                                                        colors: [
                                                          Colors.transparent,
                                                          Colors.black.withOpacity(.7),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Text over the gradient
                                                Positioned(
                                                  bottom: 8,
                                                  left: 8,
                                                  right: 8,
                                                  child: Text(
                                                    subject.title ?? '',
                                                    style: TextStyle(
                                                      fontFamily: AppFontStyle().fontRegular,
                                                      fontSize: AppFontSize(context).subNormalSize,
                                                      color: Colors.white, // ensure it's visible
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                // Favorite remove icon
                                                Positioned(
                                                  right: 0,
                                                  top: 0,
                                                  child: GestureDetector(
                                                    onTap: () => handleRemoveFavorite(subject.id!, context),
                                                    child: Icon(Icons.remove_circle, color: AppColor().dangerColor),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                ],
              ),
            ),
          );
        }));
  }
}

Widget shimmerFavoriteLoading(bool isTablet, bool isLoadingMore) {
  return Column(
      children: List.generate(isLoadingMore ? 4 : 12, (int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.only(bottom: 8),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Shimmer.fromColors(
                baseColor: AppTheme().skeletonbaseColorTheme,
                highlightColor: AppTheme().skeletonhighlightColorTheme,
                enabled: true,
                child: Container(
                  width: isTablet ? 220 : 140,
                  height: isTablet ? 110 : 85,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppTheme().disableTheme,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    enabled: true,
                    child: Container(
                      width: 140,
                      height: 14,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppTheme().disableTheme,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    enabled: true,
                    child: Container(
                      width: 160,
                      height: 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppTheme().disableTheme,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    enabled: true,
                    child: Container(
                      width: 180,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppTheme().disableTheme,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    enabled: true,
                    child: Container(
                      width: 80,
                      height: 14,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppTheme().disableTheme,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }));
}

Widget _gradeLevelTitle(BuildContext context, String gradeLevel) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: AppTheme().cardTheme, boxShadow: [
      BoxShadow(
        color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
        offset: Offset(2, 2),
        blurRadius: 5,
      ),
    ]),
    child: Row(
      children: [
        Icon(Icons.menu_book_rounded, color: AppColor().primaryColor, size: 28),
        SizedBox(width: 10),
        Text(
          gradeLevel,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            fontSize: AppFontSize(context).descriptionLargeSize,
            color: AppTheme().textTheme,
          ),
        ),
      ],
    ),
  );
}
