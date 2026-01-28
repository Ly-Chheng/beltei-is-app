import 'package:beltei_is_app/controllers/menus/history_location/history_location_controller.dart';
import 'package:beltei_is_app/screens/menus/history_location/campus_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CampusesScreen extends StatefulWidget {
  const CampusesScreen({super.key});

  @override
  State<CampusesScreen> createState() => _CampusesScreenState();
}

class _CampusesScreenState extends State<CampusesScreen> {
  final campusesController = Get.put(HistoryLocationController());
  final campusSearchValue = TextEditingController();
  RxBool isClear = false.obs;
  bool isLoadingMore = true;

  @override
  initState() {
    Get.find<HistoryLocationController>().fetchCampuses(10);
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 1));
    await campusesController.fetchCampuses(campusesController.page.value, forceRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // APP BAR
      appBar: customAppBar(
        title: 'history_location'.tr,
        context: context,
      ),

      // BODY SECTION
      body: SafeArea(
        child: Column(
          children: [
            Obx(
              () {
                final controller = campusesController;
                final data = campusesController.campusesList.value.data;
                final statusCode = campusesController.campusesList.value.code;

                if (controller.campusesIsLoading.value && data == null) {
                  return Expanded(child: campusesLoadingWidget(context, 12, context.isPhone ? 55 : 70, context.isPhone ? 55 : 70));
                }

                if (statusCode == 404 || data == null || data.isEmpty) {
                  return Expanded(child: noDataWidget(context));
                }

                // return if success
                return Expanded(
                    child: NotificationListener<ScrollEndNotification>(
                  onNotification: (notification) {
                    if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                      if (campusesController.page.value >= int.parse(campusesController.campusesList.value.total.toString())) {
                        setState(() {
                          isLoadingMore = false;
                        });
                      } else {
                        setState(() {
                          isLoadingMore = true;
                        });
                        campusesController.page.value += 10;
                      }
                      campusesController.fetchCampuses(campusesController.page.value, forceRefresh: true);
                      if (campusesController.page.value >= int.parse(campusesController.campusesList.value.total.toString())) return false;
                    }
                    return false;
                  },
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    backgroundColor: AppColor().primaryColor,
                    color: AppColor().lightCard,
                    strokeWidth: 3,
                    child: ListView(
                      padding: EdgeInsets.all(10),
                      children: [
                        ...data.map((item) {
                          return GestureDetector(
                            onTap: () => Get.to(() => CampusDetailScreen(
                                  campusId: item.id ?? 0,
                                  categoryId: item.category ?? 0,
                                  title: item.title ?? '',
                                  videoUrl: item.videoUrl ?? '',
                                )),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              margin: EdgeInsets.only(bottom: 6),
                              decoration: BoxDecoration(
                                color: AppTheme().cardTheme,
                                borderRadius: BorderRadius.circular(12),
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
                                  // image thumbnail
                                  customImageView(imageUrl: item.images ?? '', width: context.isPhone ? 55 : 70, height: context.isPhone ? 55 : 70, fit: BoxFit.fill, borderRadius: 12),
                                  SizedBox(width: context.isPhone ? 12 : 24),
                                  // Campus name
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.title ?? '',
                                          style: TextStyle(
                                            fontFamily: AppFontStyle().fontMedium,
                                            fontSize: AppFontSize(context).normalTextSize,
                                            color: AppTheme().textTheme,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        // loading more

                        if (isLoadingMore) campusesLoadingWidget(context, 2, context.isPhone ? 55 : 70, context.isPhone ? 55 : 70),
                      ],
                    ),
                  ),
                ));
              },
            ),
          ],
        ),
      ),
    );
  }
}

Widget campusesLoadingWidget(BuildContext context, int numCard, double width, double height) {
  return SingleChildScrollView(
    child: Column(
      children: List.generate(numCard, (index) {
        return Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            margin: EdgeInsets.only(bottom: 5),
            decoration: BoxDecoration(
              color: AppTheme().cardTheme,
              borderRadius: BorderRadius.circular(12),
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
                shimmerLoadingWidget(width: width, height: height, borderRadius: 12),
                SizedBox(width: 12),
                shimmerLoadingWidget(width: index % 2 == 0 ? 200 : 140, height: 16, borderRadius: 12),
              ],
            ));
      }),
    ),
  );
}
