import 'package:beltei_is_app/controllers/menus/job_opportunity/job_opportunitiy_controller.dart';
import 'package:beltei_is_app/screens/menus/job_opportunity/job_opportunity_detail_screen.dart';
import 'package:beltei_is_app/screens/menus/news/news_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JobOpportunityScreen extends StatefulWidget {
  const JobOpportunityScreen({super.key});

  @override
  State<JobOpportunityScreen> createState() => _JobOpportunityScreenState();
}

class _JobOpportunityScreenState extends State<JobOpportunityScreen> {
  final jobOpportunityController = Get.put(JobOpportunitiyController());

  @override
  void initState() {
    jobOpportunityController.fetchJobOpportunity();
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    jobOpportunityController.fetchJobOpportunity();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        // APP BAR
        appBar: customAppBar(title: 'job_opportunity'.tr, context: context),

        // BODY SECTION
        body: Obx(() {
          final data = jobOpportunityController.jobOpportunityList.value.data;
          final statusCode = jobOpportunityController.jobOpportunityList.value.code;

          if (statusCode == 404) return noDataWidget(context);
          // if (data == null) return Text('No Data Available');
          if (data == null) return newsListLoading(10, context);

          return SafeArea(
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
                      onTap: () => Get.to(() => JobOpportunityDetailScreen(
                            jobOpportunityId: item.id ?? 0,
                            date: item.createdAt ?? '',
                          )),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        margin: EdgeInsets.only(bottom: 8),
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
                            ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: AppTheme().disableTheme,
                                ),
                                child: customImageView(
                                  imageUrl: item.images ?? '',
                                  width: isTablet ? 185 : 120,
                                  height: isTablet ? 125 : 80,
                                  fit: BoxFit.contain,
                                  borderRadius: 5,
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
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
                                  SizedBox(height: 5),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        item.createdAt ?? '',
                                        style: TextStyle(
                                          fontFamily: AppFontStyle().fontRegular,
                                          fontSize: AppFontSize(context).subNormalSize,
                                          color: AppColor().secondaryText,
                                        ),
                                      ),
                                      // RichText(
                                      //   text: TextSpan(children: [
                                      //     TextSpan(
                                      //       text: item.views.toString(),
                                      //       style: TextStyle(
                                      //         color: AppColor().secondaryText,
                                      //         fontSize: AppFontSize(context).subNormalSize,
                                      //         fontFamily: AppFontStyle().fontRegular,
                                      //       ),
                                      //     ),
                                      //     TextSpan(
                                      //       text: ' views'.tr,
                                      //       style: TextStyle(
                                      //         color: AppColor().secondaryText,
                                      //         fontSize: AppFontSize(context).subNormalSize,
                                      //         fontFamily: AppFontStyle().fontRegular,
                                      //       ),
                                      //     ),
                                      //   ]),
                                      // ),
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  })
                ],
              ),
            ),
          );
        }));
  }
}
