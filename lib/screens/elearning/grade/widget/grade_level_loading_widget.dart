// WIDGET CUSTOM LOADING SUBCATEGORIES
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget subcategoriesLoadingWidget(bool isTablet, BuildContext context) {
  return SingleChildScrollView(
      padding: EdgeInsets.all(isTablet ? 12 : 8),
      child: Column(
        children: [
          ...List.generate(2, (index) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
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
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          shimmerLoadingWidget(width: isTablet ? 100 : 70, height: isTablet ? 140 : 100, color: AppTheme().borderTheme),
                          SizedBox(width: 50),
                          shimmerLoadingWidget(width: isTablet ? 170 : 120, height: isTablet ? 20 : 18, color: AppTheme().borderTheme),
                        ],
                      ),
                    ),
                    Column(children: [
                      ...List.generate(6, (index) {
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
                    ]),
                  ],
                ),
              ),
            );
          })
        ],
      ));
}
