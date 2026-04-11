import 'package:beltei_is_app/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

Widget shimmerLoadingWidget({
  double? height,
  double? width,
  Color? color,
  double? borderRadius,
}) {
  return Shimmer.fromColors(
    period: Duration(milliseconds: 2000),
    baseColor: color ?? AppTheme().skeletonbaseColorTheme,
    highlightColor: AppTheme().skeletonhighlightColorTheme,
    enabled: true,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? 10),
        color: AppTheme().disableTheme,
      ),
    ),
  );
}

Widget shimmerLoadingNotificationDetail(BuildContext context) {
  return SingleChildScrollView(
    padding: EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...List.generate(2, (int index) {
          return Shimmer.fromColors(
            baseColor: AppTheme().disableTheme,
            highlightColor: AppTheme().skeletonhighlightColorTheme,
            enabled: true,
            child: Container(
              width: double.infinity,
              height: 16,
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppTheme().disableTheme,
              ),
            ),
          );
        }),
        SizedBox(height: 4),
        Shimmer.fromColors(
          baseColor: AppTheme().disableTheme,
          highlightColor: AppTheme().skeletonhighlightColorTheme,
          enabled: true,
          child: Container(
            width: 100,
            height: 10,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: AppTheme().borderTheme,
            ),
          ),
        ),
        SizedBox(height: 8),
        Divider(color: AppColor().secondaryText.withOpacity(0.3)),
        SizedBox(height: 8),
        ...List.generate(10, (int index) {
          return Shimmer.fromColors(
            baseColor: AppTheme().disableTheme,
            highlightColor: AppTheme().skeletonhighlightColorTheme,
            enabled: true,
            child: Container(
              width: double.infinity,
              height: 12,
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppTheme().disableTheme,
              ),
            ),
          );
        }),
        SizedBox(height: 4),
        ...List.generate(3, (int index) {
          return Shimmer.fromColors(
            baseColor: AppTheme().disableTheme,
            highlightColor: AppTheme().skeletonhighlightColorTheme,
            enabled: true,
            child: Container(
              width: double.infinity,
              height: 200,
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppTheme().borderTheme,
              ),
            ),
          );
        })
      ],
    ),
  );
}

/// BUY COURSE SHIMMER
Widget shimmerBuyCourseScreen(BuildContext context) {
  return SingleChildScrollView(
    child: Column(
      children: [
        ...List.generate(4, (int index) {
          return Container(
              margin: EdgeInsets.only(bottom: 10),
              padding: EdgeInsets.all(15),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  shimmerLoadingWidget(
                    height: 16,
                    width: 200,
                    // color: AppTheme().disableTheme,
                    borderRadius: 12,
                  ),
                  SizedBox(height: 8),
                  shimmerLoadingWidget(
                    height: 16,
                    width: 100,
                    // color: AppTheme().disableTheme,
                    borderRadius: 12,
                  ),
                ],
              ));
        }),
      ],
    ),
  );
}
