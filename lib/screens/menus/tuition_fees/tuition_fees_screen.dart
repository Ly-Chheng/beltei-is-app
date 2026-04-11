import 'package:beltei_is_app/controllers/menus/tuition_fees/tuition_fees_controller.dart';
import 'package:beltei_is_app/screens/menus/school_program/school_program_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TuitionFeeScreen extends StatefulWidget {
  const TuitionFeeScreen({super.key});

  @override
  State<TuitionFeeScreen> createState() => _TuitionFeeScreenState();
}

class _TuitionFeeScreenState extends State<TuitionFeeScreen> {
  final tuitionFeesCon = Get.put(TuitionFeesController());
  @override
  void initState() {
    Get.find<TuitionFeesController>().fetchTuitionFees();
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    await tuitionFeesCon.fetchTuitionFees(forceRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'tuitionfees'.tr, context: context),
      body: Obx(() {
        final data = tuitionFeesCon.tuitionFeeList.value.data;
        final statusCode = tuitionFeesCon.tuitionFeeList.value.code;

        if (tuitionFeesCon.isLoading.value && data == null) {
          return loadingWidget(context);
        }

        if (statusCode == 404 || data == null || data.isEmpty) {
          return Expanded(child: noDataWidget(context));
        }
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
                              item.program ?? '',
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontMedium,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().infoColor,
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
                                  onTap: () => Get.to(() => SchoolProgramDetailScreen(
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
                                      'price_list'.tr,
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
              SizedBox(height: 100),
            ],
          ),
        );
      }),
    );
  }
}
