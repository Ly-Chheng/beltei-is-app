import 'package:beltei_is_app/controllers/menus/main_program/school_program_controller.dart';
import 'package:beltei_is_app/screens/menus/main_program/main_program_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainProgramScreen extends StatefulWidget {
  const MainProgramScreen({super.key});

  @override
  State<MainProgramScreen> createState() => _MainProgramScreenState();
}

class _MainProgramScreenState extends State<MainProgramScreen> {
  final mainProgramController = Get.put(SchoolProgramController());

  @override
  void initState() {
    Get.find<SchoolProgramController>().fetchSchoolProgram();
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    // mainProgramController.fetchSchoolProgram();
    await mainProgramController.fetchSchoolProgram(forceRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // APP BAR
      appBar: customAppBar(
        title: 'main_program'.tr,
        context: context,
      ),

      // BODY SECTION
      body: Obx(() {
        final data = mainProgramController.mainProgramList.value.data;
        final statusCode = mainProgramController.mainProgramList.value.code;

        // ✅ show loading ONLY if loading & no cached data
        if (mainProgramController.mainProgramsIsLoading.value && data == null) {
          return mainProgramShimmerLoader(context);
        }

        // ✅ no data
        if (statusCode == 404 || data == null || data.isEmpty) {
          return Expanded(child: noDataWidget(context));
        }
        // if (data == null) return mainProgramShimmerLoader(context);
        // if (statusCode == 404) return Expanded(child: noDataWidget(context));
        return RefreshIndicator(
          onRefresh: _refresh,
          backgroundColor: AppColor().primaryColor,
          color: AppColor().lightCard,
          strokeWidth: 3,
          child: ListView(
            padding: EdgeInsets.all(10),
            children: [
              ...data.map((item) {
                return Container(
                  padding: EdgeInsets.only(left: 10, right: 15, top: 10, bottom: 10),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // image thumbnail
                      customImageView(
                        imageUrl: item.images ?? '',
                        width: context.isPhone ? 80 : 100,
                        height: context.isPhone ? 80 : 100,
                        fit: BoxFit.fill,
                        borderRadius: 12,
                        radius: 8,
                      ),

                      SizedBox(width: 12),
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
                                color: AppColor().infoColor,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 5),
                            Text(
                              item.description ?? '',
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).subNormalSize,
                                color: AppTheme().textTheme.withOpacity(.9),
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  onTap: () => Get.to(() => MainProgramDetailScreen(
                                        webUrl: item.booklet ?? '',
                                        title: 'main_program_detail'.tr,
                                        type: 'pdf',
                                      )),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: AppColor().secondaryText.withOpacity(.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      'booklet'.tr,
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontRegular,
                                        fontSize: AppFontSize(context).subNormalSize,
                                        color: AppTheme().textTheme,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () => Get.to(() => MainProgramDetailScreen(
                                        webUrl: item.link ?? '',
                                        title: 'main_program_detail'.tr,
                                        type: 'web',
                                      )),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                        color: AppColor().secondaryText.withOpacity(.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      'read_more'.tr,
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontRegular,
                                        fontSize: AppFontSize(context).subNormalSize,
                                        color: AppTheme().textTheme,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      }),
    );
  }
}

Widget mainProgramShimmerLoader(BuildContext context) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(10),
    child: Column(
      children: List.generate(
        5,
        (index) {
          return Container(
            margin: EdgeInsets.only(bottom: 10),
            padding: EdgeInsets.only(left: 10, right: 15, top: 10, bottom: 10),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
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
                shimmerLoadingWidget(width: 80, height: 80, borderRadius: 12),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      shimmerLoadingWidget(width: 200, height: 18, borderRadius: 12),
                      SizedBox(height: 10),
                      shimmerLoadingWidget(width: double.infinity, height: 12, borderRadius: 12),
                      SizedBox(height: 4),
                      shimmerLoadingWidget(width: 240, height: 12, borderRadius: 12),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          shimmerLoadingWidget(width: 100, height: 35, borderRadius: 12),
                          SizedBox(width: 12),
                          shimmerLoadingWidget(width: 100, height: 35, borderRadius: 12),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    ),
  );
}
