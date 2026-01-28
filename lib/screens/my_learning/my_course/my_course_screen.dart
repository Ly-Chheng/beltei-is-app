import 'package:beltei_is_app/controllers/my_learning/my_course/my_course_controller.dart';
import 'package:beltei_is_app/controllers/bottomNavigationBar/navigationbar.dart';
import 'package:beltei_is_app/models/my_learning/my_course/my_course_model.dart';
import 'package:beltei_is_app/screens/elearning/subject/subject_screen.dart';
import 'package:beltei_is_app/screens/my_learning/favorite/favorite_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/utils/fomat_date.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class MyCourseScreen extends StatefulWidget {
  final int? tabIndex;
  const MyCourseScreen({super.key, required this.tabIndex});

  @override
  State<MyCourseScreen> createState() => _MyCourseScreenState();
}

class _MyCourseScreenState extends State<MyCourseScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final controller = Get.put(BottomNavigationBarController());
  final myCourseController = Get.put(MyCourseController());

  @override
  void initState() {
    initializeDateFormatting();
    myCourseController.fetchMyCourse();
    myCourseController.fetchMyExpiredCourse(context);
    _tabController = TabController(length: 3, vsync: this, initialIndex: widget.tabIndex ?? 0);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    myCourseController.fetchMyCourse();
    myCourseController.fetchMyExpiredCourse(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        //* App Bar
        appBar: AppBar(
          title: Text(
            'my_course'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).titleSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
            ),
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          iconTheme: const IconThemeData(
            color: Colors.white,
          ),
          leading: IconButton(
            onPressed: () {
              final controller = Get.find<BottomNavigationBarController>();
              controller.selectedIndex.value = 1;
              Get.back();
            },
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
          scrolledUnderElevation: 0,
          backgroundColor: AppColor().primaryColor,
        ),

        //* Body Section
        body: Obx(() {
          final activeCourses = myCourseController.myCourseList.value.data;
          final expiredCourses = myCourseController.myCourseExpiredList.value.data;

          return Column(
            children: [
              // TAB BAR SECTION
              Padding(
                padding: EdgeInsets.all(context.isTablet ? 20 : 12),
                child: Container(
                  padding: EdgeInsets.all(3),
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppTheme().borderTheme,
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: AppColor().primaryColor,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    labelColor: AppColor().lightCard,
                    indicatorSize: TabBarIndicatorSize.tab,
                    unselectedLabelColor: AppColor().secondaryText,
                    splashFactory: NoSplash.splashFactory,
                    overlayColor: WidgetStatePropertyAll(Colors.transparent),
                    dividerColor: Colors.transparent,
                    labelStyle: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).normalTextSize,
                      color: AppColor().lightCard,
                    ),
                    tabs: [
                      Tab(text: 'active_course'.tr),
                      Tab(text: 'expired_course'.tr),
                      Tab(text: 'favorite'.tr),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),

              // TAB RESPONSE Section
              Expanded(
                child: TabBarView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: _tabController,
                  children: <Widget>[
                    // active courses
                    activeCourses == null
                        ? myCourseController.myCourseList.value.code == 404
                            ? noDataWidget(context)
                            : shimmerMyCourse(context, true)
                        : ActiveCourseCard(
                            activeCourse: activeCourses,
                            refresh: _refresh,
                          ),

                    // expired courses
                    expiredCourses == null
                        ? myCourseController.myCourseExpiredList.value.code == 404
                            ? noDataWidget(context)
                            : shimmerMyCourse(context, true)
                        : ExpiredCourseCard(expiredCourse: expiredCourses, refresh: _refresh),

                    // favorite courses
                    FavoriteScreen()
                  ],
                ),
              ),
            ],
          );
        }));
  }
}

// Updated Course Card Widget
class ActiveCourseCard extends StatelessWidget {
  final List<MyCourseData> activeCourse;
  final Future<void> Function() refresh;

  const ActiveCourseCard({
    super.key,
    required this.activeCourse,
    required this.refresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: refresh,
      backgroundColor: AppColor().primaryColor,
      color: AppColor().lightCard,
      strokeWidth: 3,
      child: ListView(
        children: [
          ...activeCourse.map((item) {
            return Column(
              children: [
                GestureDetector(
                  onTap: () => Get.to(() => SubjectScreen(title: item.title ?? '', gradeLevelId: item.id ?? 0, isPaid: true)),
                  child: Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 12, left: context.isTablet ? 20 : 12, right: context.isTablet ? 20 : 12),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme().cardTheme,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme().borderTheme.withOpacity(.7), width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                          offset: Offset(2, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Course Thumbnail
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: customImageView(imageUrl: item.image ?? '', width: double.infinity, height: 200, fit: BoxFit.fill),
                        ),
                        SizedBox(height: 12),

                        //* Course Title
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // title
                                Text(
                                  item.title ?? '',
                                  style: TextStyle(
                                    fontFamily: AppFontStyle().fontMedium,
                                    fontSize: AppFontSize(context).descriptionLargeSize,
                                    color: AppTheme().textTheme,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),

                                // start date
                                Row(
                                  children: [
                                    Icon(Icons.calendar_month_rounded, color: AppColor().secondaryText, size: 16),
                                    SizedBox(width: 10),
                                    Text("${formatCreatedAt(item.startDate.toString(), showTime: false)} - ${formatCreatedAt(item.expiresAt.toString(), showTime: false)}",
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontRegular,
                                          fontSize: AppFontSize(context).subNormalSize,
                                          color: AppColor().secondaryText,
                                        )),
                                  ],
                                ),
                                const SizedBox(height: 2),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        // Course Progress
                        LinearPercentIndicator(
                          percent: double.parse(item.progress.toString()) / 100,
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          barRadius: const Radius.circular(10),
                          progressColor: AppColor().primaryColor,
                          lineHeight: 8.0,
                          animation: true,
                          trailing: Text(
                            '${(double.parse(item.progress.toString()))} %',
                            style: TextStyle(
                              fontSize: AppFontSize(context).subNormalSize,
                              color: AppTheme().textTheme,
                              fontFamily: AppFontStyle().fontMedium,
                            ),
                          ),
                          backgroundColor: AppColor().primaryColor.withOpacity(0.2),
                        ),
                        SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 5),
              ],
            );
          }),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}

// Expired Course Card Widget
class ExpiredCourseCard extends StatelessWidget {
  final List<MyCourseData> expiredCourse;
  final Future<void> Function() refresh;

  const ExpiredCourseCard({
    super.key,
    required this.expiredCourse,
    required this.refresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: refresh,
      backgroundColor: AppColor().primaryColor,
      color: AppColor().lightCard,
      strokeWidth: 3,
      child: ListView(
        children: [
          ...expiredCourse.map((item) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                bottom: 8,
                left: context.isTablet ? 20 : 12,
                right: context.isTablet ? 20 : 12,
              ),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme().borderTheme.withOpacity(.7),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                    offset: Offset(2, 2),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Course Info
                  Row(
                    children: [
                      // Thumbnail
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: customImageView(
                              imageUrl: item.image ?? '',
                              width: 110,
                              height: 70,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Positioned(
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: AppColor().darkCard.withOpacity(0.6),
                              ),
                              child: Icon(
                                Icons.play_arrow_rounded,
                                color: AppColor().lightCard,
                                size: 28,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 12),

                      //* Course Title
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // title
                            Text(
                              item.title ?? '',
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontMedium,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppTheme().textTheme,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),

                            // start date
                            Row(
                              children: [
                                Icon(Icons.calendar_month_rounded, color: AppColor().secondaryText, size: 16),
                                SizedBox(width: 5),
                                Text(
                                  item.startDate.toString(),
                                  style: TextStyle(
                                    fontFamily: AppFontStyle().fontRegular,
                                    fontSize: AppFontSize(context).subNormalSize,
                                    color: AppColor().secondaryText,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),

                            // expired date
                            Row(
                              children: [
                                Icon(Icons.calendar_month_rounded, color: AppColor().secondaryText, size: 16),
                                SizedBox(width: 5),
                                Text(
                                  item.expiresAt.toString(),
                                  style: TextStyle(
                                    fontFamily: AppFontStyle().fontRegular,
                                    fontSize: AppFontSize(context).subNormalSize,
                                    color: AppColor().secondaryText,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

// Shimmer load for active course and expired course
Widget shimmerMyCourse(BuildContext context, bool isActive) {
  return SingleChildScrollView(
    child: Column(
      children: [
        ...List.generate(10, (int index) {
          return Container(
            width: double.infinity,
            margin: EdgeInsets.only(
              bottom: 12,
              left: context.isTablet ? 20 : 12,
              right: context.isTablet ? 20 : 12,
            ),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTheme().borderTheme.withOpacity(.7),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                    offset: Offset(2, 2),
                    blurRadius: 5,
                  ),
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                shimmerLoadingWidget(width: double.infinity, height: 200, color: AppTheme().borderTheme),
                const SizedBox(height: 10),
                shimmerLoadingWidget(width: 200, height: 20, color: AppTheme().borderTheme),
                const SizedBox(height: 10),
                shimmerLoadingWidget(width: 240, height: 10, color: AppTheme().borderTheme),
                const SizedBox(height: 10),
                shimmerLoadingWidget(width: double.infinity, height: 10, color: AppTheme().borderTheme),
              ],
            ),
          );
        }),
      ],
    ),
  );
}
