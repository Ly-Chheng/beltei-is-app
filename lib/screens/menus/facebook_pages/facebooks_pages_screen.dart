import 'dart:io';

import 'package:beltei_is_app/controllers/menus/facebook_pages/facebook_pages_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class FacebooksPagesScreen extends StatefulWidget {
  const FacebooksPagesScreen({super.key});

  @override
  State<FacebooksPagesScreen> createState() => _FacebooksPagesScreenState();
}

class _FacebooksPagesScreenState extends State<FacebooksPagesScreen> {
  final facebookPagesController = Get.put(FacebookPagesController());
  final pageSearchValue = TextEditingController();
  RxBool isLoadingMore = false.obs;
  RxBool isClear = false.obs;

  @override
  void initState() {
    facebookPagesController.fetchFacebookPages(facebookPagesController.page.value, pageSearchValue.text);
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    facebookPagesController.fetchFacebookPages(facebookPagesController.page.value, pageSearchValue.text, forceRefresh: true);
  }

  void openFacebookLink(String id) async {
    final String appLink = 'fb://profile/$id';
    final String fanpageUrlForApp = 'fb://page/$id';
    final String browserLink = 'https://www.facebook.com/$id';

    if (await canLaunchUrl(Uri.parse(appLink))) {
      if (Platform.isIOS) {
        await launchUrl(Uri.parse(appLink));
      } else {
        await launchUrl(Uri.parse(fanpageUrlForApp));
      }
    } else {
      await launchUrl(Uri.parse(browserLink), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        resizeToAvoidBottomInset: true,

        // APP BAR
        appBar: customAppBar(
          title: 'facebook'.tr,
          context: context,
        ),

        // BODY SECTION
        body: SafeArea(
          child: Column(
            children: [
              // SEARCH BAR
              Container(
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().lightDisableColor.withOpacity(.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.2) : AppColor().primaryColor.withOpacity(0.1),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                            child: Icon(
                              Icons.search,
                              size: 24,
                              color: Get.isDarkMode ? AppColor().lightCard : AppColor().primaryColor,
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              child: TextField(
                                controller: pageSearchValue,
                                onChanged: (value) {
                                  facebookPagesController.fetchFacebookPages(facebookPagesController.page.value, value, forceRefresh: true);
                                  if (value.isEmpty) {
                                    isClear.value = false;
                                  } else {
                                    isClear.value = true;
                                  }
                                },
                                cursorColor: Get.isDarkMode ? AppColor().lightActive : AppColor().primaryColor,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.all(8),
                                  hintText: 'typing_to_search_campuses'.tr,
                                  hintStyle: TextStyle(
                                    fontFamily: AppFontStyle().fontRegular,
                                    fontSize: AppFontSize(context).normalTextSize,
                                    color: Get.isDarkMode ? AppColor().lightCard.withOpacity(0.6) : AppColor().secondaryText,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(100.0),
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(100.0),
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                  ),
                                ),
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: AppFontStyle().fontRegular,
                                  color: AppTheme().textTheme,
                                ),
                                maxLines: 1, // Allows the TextField to grow
                                minLines: 1, // Starts with one line
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            isClear.value == false
                                ? SizedBox()
                                : Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: GestureDetector(
                                      onTap: () => {
                                        isClear.value = false,
                                        pageSearchValue.text = '',
                                        facebookPagesController.fetchFacebookPages(facebookPagesController.page.value, '', forceRefresh: true),
                                      },
                                      child: Icon(Icons.cancel, color: AppColor().secondaryText.withOpacity(.7)),
                                    ),
                                  ),
                          ],
                        );
                      },
                    )
                  ],
                ),
              ),

              // LIST DATA FACEBOOK PAGES
              Obx(() {
                final controller = facebookPagesController;
                final data = facebookPagesController.facebookPagesList.value.data;
                final statusCode = facebookPagesController.facebookPagesList.value.code;
                final totalPage = facebookPagesController.facebookPagesList.value.total;

                if (controller.facebookPagesIsLoading.value && data == null) {
                  return Expanded(child: facebookPagesLoadingWidget(context, 8, context.isTablet ? 70 : 55, context.isTablet ? 70 : 55));
                }

                if (statusCode == 404 || data == null || data.isEmpty) {
                  return Expanded(child: noDataWidget(context));
                }

                // return if success
                return Expanded(
                    child: NotificationListener<ScrollEndNotification>(
                  onNotification: (notification) {
                    if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                      if (controller.page.value >= int.parse(totalPage.toString())) {
                        isLoadingMore.value = false;
                      } else {
                        isLoadingMore.value = true;
                        controller.page.value += 10;
                      }
                      controller.fetchFacebookPages(controller.page.value, pageSearchValue.text, forceRefresh: true);
                      if (controller.page.value >= int.parse(totalPage.toString())) return false;
                    }
                    return false;
                  },
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    backgroundColor: AppColor().primaryColor,
                    color: AppColor().lightCard,
                    strokeWidth: 3,
                    child: ListView(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      children: [
                        ...data.map((item) {
                          return GestureDetector(
                            onTap: () {
                              openFacebookLink(item.faceId.toString());
                            },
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
                                  // image thumbnail
                                  customImageView(imageUrl: item.images ?? '', width: context.isTablet ? 70 : 55, height: context.isTablet ? 70 : 55, fit: BoxFit.fill, borderRadius: 12),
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
                                            color: AppTheme().textTheme,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          item.nickname ?? '',
                                          style: TextStyle(
                                            fontFamily: AppFontStyle().fontRegular,
                                            fontSize: AppFontSize(context).subNormalSize,
                                            color: AppColor().secondaryText,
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

                        if (isLoadingMore.value) facebookPagesLoadingWidget(context, 2, context.isTablet ? 70 : 55, context.isTablet ? 70 : 55),
                      ],
                    ),
                  ),
                ));
              }),
            ],
          ),
        ),
      ),
    );
  }
}

Widget facebookPagesLoadingWidget(BuildContext context, int numCard, double width, double height) {
  return SingleChildScrollView(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(numCard, (index) {
        return Container(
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
                shimmerLoadingWidget(width: width, height: height, borderRadius: 12),
                SizedBox(width: 12),
                shimmerLoadingWidget(width: index % 2 == 0 ? 200 : 140, height: 16, borderRadius: 12),
              ],
            ));
      }),
    ),
  );
}
