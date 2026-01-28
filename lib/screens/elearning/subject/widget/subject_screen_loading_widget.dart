// WIDGET CUSTOM LOADING SUBCATEGORIES
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';

Widget subjectsLoadingWidget(bool isTablet, BuildContext context) {
  return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 12 : 8),
      child: Column(
        children: [
          ...List.generate(2, (index) {
            return Column(
              children: [
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: shimmerLoadingWidget(width: isTablet ? 240 : 150, height: isTablet ? 24 : 20, color: AppTheme().borderTheme),
                    ),
                    // index != 0 ? SizedBox() : shimmerLoadingWidget(width: isTablet ? 120 : 100, height: isTablet ? 20 : 44, color: AppTheme().borderTheme),
                  ],
                ),
                Column(
                  children: [
                    ...List.generate(4, (index) {
                      return Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme().borderTheme, width: 1),
                          color: AppTheme().cardTheme,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        margin: EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            shimmerLoadingWidget(width: isTablet ? 200 : 140, height: isTablet ? 110 : 80, color: AppTheme().borderTheme, borderRadius: 5),
                            SizedBox(width: 20),
                            shimmerLoadingWidget(width: index % 2 == 0 ? 120 : 140, height: 16, color: AppTheme().borderTheme),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ],
            );
          })
        ],
      ));
}
