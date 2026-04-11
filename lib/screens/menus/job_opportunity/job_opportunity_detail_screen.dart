import 'package:beltei_is_app/controllers/menus/job_opportunity/job_opportunitiy_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class JobOpportunityDetailScreen extends StatefulWidget {
  final int jobOpportunityId;
  final String date;
  const JobOpportunityDetailScreen({super.key, required this.jobOpportunityId, required this.date});

  @override
  State<JobOpportunityDetailScreen> createState() => _JobOpportunityDetailScreenState();
}

class _JobOpportunityDetailScreenState extends State<JobOpportunityDetailScreen> {
  final jobOpportunityController = Get.put(JobOpportunitiyController());

  @override
  void initState() {
    jobOpportunityController.fetchJobOpportunityDetail(widget.jobOpportunityId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // APP BAR
      appBar: customAppBar(
        title: 'news_detail'.tr,
        context: context,
      ),

      // BODY SECTION
      body: Obx(
        () {
          final data = jobOpportunityController.jobOpportunityDetail.value.data;
          final statusCode = jobOpportunityController.jobOpportunityDetail.value.code;
          if (statusCode == 404) return Expanded(child: noDataWidget(context));
          if (data == null || jobOpportunityController.jobOpportunityDetailIsLoading.value == true) {
            return loadingWidget(context);
            // return shimmerLoadingNotificationDetail(context);
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Text(
                  data.first.title ?? '',
                  style: TextStyle(
                    fontSize: AppFontSize(context).descriptionLargeSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppTheme().textTheme,
                  ),
                ),
                SizedBox(height: 10),
                // Notification Release date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.date,
                      style: TextStyle(
                        fontSize: AppFontSize(context).subNormalSize,
                        fontFamily: AppFontStyle().fontRegular,
                        color: AppColor().secondaryText,
                      ),
                    ),
                    data.first.share == null
                        ? SizedBox()
                        : GestureDetector(
                            onTap: () => launchUrl(Uri.parse(data.first.share!)),
                            child: Row(
                              children: [
                                Icon(Icons.open_in_new, color: AppColor().primaryColor, size: 20),
                                SizedBox(width: 5),
                                Text(
                                  'share'.tr,
                                  style: TextStyle(
                                    fontSize: AppFontSize(context).normalTextSize,
                                    fontFamily: AppFontStyle().fontRegular,
                                    color: AppColor().primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          )
                  ],
                ),
                SizedBox(height: 12),
                Divider(color: AppColor().secondaryText.withOpacity(0.3)),
                SizedBox(height: 12),

                //* Notification description
                Text(
                  data.first.description ?? '',
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontRegular,
                    color: AppTheme().textTheme,
                    height: 1.7,
                  ),
                ),
                SizedBox(height: 24),

                //* Notification albums
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppTheme().disableTheme,
                    ),
                    child: data.first.images!.isEmpty
                        ? shimmerLoadingWidget(
                            width: double.infinity,
                            height: isTablet ? 300 : 300,
                            borderRadius: 5,
                            color: AppTheme().disableTheme,
                          )
                        : customImageView(
                            imageUrl: data.first.images ?? '',
                            fit: BoxFit.contain,
                            borderRadius: 5,
                          ),
                  ),
                ),
                SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }
}
