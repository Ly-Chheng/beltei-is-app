import 'package:beltei_is_app/controllers/menus/news/news_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewsItemWidget extends StatelessWidget {
  final int newsId;
  final String pdfFile;
  final String categoriesName;
  final String title;
  final String createdAt;
  final String views;
  final bool read;
  final String imageUrl;
  final int isVideo;
  final bool isSearch;
  final Function onPressed;

  const NewsItemWidget({
    super.key,
    required this.newsId,
    required this.pdfFile,
    required this.categoriesName,
    required this.title,
    required this.createdAt,
    required this.views,
    required this.imageUrl,
    required this.onPressed,
    required this.read,
    required this.isVideo,
    required this.isSearch,
  });

  @override
  Widget build(BuildContext context) {
    final newController = Get.find<NewsController>();
    final language = isSearch ? newController.selectCateSearchLanguage.value : newController.selectCateLanguage.value;
    final isTablet = context.isTablet;
    return GestureDetector(
      onTap: () {
        onPressed();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        margin: EdgeInsets.only(bottom: 3),
        decoration: BoxDecoration(
          color: read ? AppTheme().cardTheme : AppTheme().activeTheme,
          boxShadow: [
            BoxShadow(
              color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
              offset: Offset(2, 2),
              blurRadius: 5,
            ),
          ],
        ),
        child: Stack(
          children: [
            Row(
              children: [
                Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: AppTheme().disableTheme,
                        ),
                        child: customImageView(
                          imageUrl: imageUrl,
                          width: isTablet ? 185 : 120,
                          height: isTablet ? 125 : 80,
                          fit: BoxFit.contain,
                          borderRadius: 5,
                        ),
                      ),
                    ),
                    if (isVideo == 1) Positioned(child: Image.asset('assets/images/others/icon_youtube.png', width: isTablet ? 50 : 35)),
                  ],
                ),
                SizedBox(width: isTablet ? 20 : 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5),
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: read
                              ? checkLanguage(language)
                              : language == 'kh'
                                  ? AppFonts().fontKhBold
                                  : AppFonts().fontEngMedium,
                          fontFamilyFallback: [AppFontStyle().fontRegular],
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
                          Text(createdAt,
                              style: TextStyle(
                                fontFamily: checkLanguage(language),
                                fontSize: AppFontSize(context).subNormalSize,
                                color: AppColor().secondaryText,
                              )),
                          Text(
                            views,
                            style: TextStyle(
                              fontFamily: checkLanguage(language),
                              fontSize: AppFontSize(context).subNormalSize,
                              color: AppColor().secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Icon(
                Icons.circle,
                size: 10,
                color: read ? AppTheme().cardTheme : AppColor().dangerColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String checkLanguage(String language) {
  switch (language) {
    case 'en':
      return AppFonts().fontEngRegular;
    case 'kh':
      return AppFonts().fontKhRegular;
    case 'cn':
      return AppFonts().fontChiRegular;
    default:
      return AppFonts().fontKhRegular;
  }
}
