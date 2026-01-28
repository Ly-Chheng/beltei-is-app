import 'dart:io';

import 'package:beltei_is_app/controllers/menus/contacts/contact_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:beltei_is_app/widgets/shimmer_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _contactController = Get.put(ContactController());

  RxBool isClear = false.obs;
  RxBool isLoadingMore = false.obs;
  final contactSearchValue = TextEditingController();

  @override
  void initState() {
    Get.find<ContactController>().fetchContacts(_contactController.page.value, contactSearchValue.text);
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    _contactController.fetchContacts(_contactController.page.value, contactSearchValue.text, forceRefresh: true);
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

        // APP BAR SECTION
        appBar: customAppBar(title: 'contact'.tr, context: context),

        // BODY SECTION
        body: SafeArea(
          child: Column(
            children: [
              // Search Bar
              Container(
                decoration: BoxDecoration(),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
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
                                  controller: contactSearchValue,
                                  onChanged: (value) {
                                    _contactController.fetchContacts(_contactController.page.value, value, forceRefresh: true);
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
                                          contactSearchValue.text = '',
                                          _contactController.fetchContacts(_contactController.page.value, contactSearchValue.text, forceRefresh: true),
                                        },
                                        child: Icon(
                                          Icons.cancel,
                                          color: AppColor().secondaryText.withOpacity(.7),
                                        ),
                                      ),
                                    ),
                            ],
                          );
                        },
                      )
                    ],
                  ),
                ),
              ),

              // Contact List
              Obx(
                () {
                  final controller = _contactController;
                  final data = _contactController.contactList.value.data;
                  final statusCode = _contactController.contactList.value.code;
                  final totalPage = _contactController.contactList.value.total;

                  if (controller.contactListIsLoading.value && data == null) {
                    return Expanded(child: contactListLoading(10, context.isTablet));
                  }

                  if (statusCode == 404 || data == null || data.isEmpty) {
                    return Expanded(child: noDataWidget(context));
                  }

                  return Expanded(
                    child: RefreshIndicator(
                      onRefresh: _refresh,
                      backgroundColor: AppColor().primaryColor,
                      color: AppColor().lightCard,
                      strokeWidth: 3,
                      child: NotificationListener<ScrollEndNotification>(
                        onNotification: (notification) {
                          if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                            if (controller.page.value >= int.parse(totalPage.toString())) {
                              isLoadingMore.value = false;
                            } else {
                              isLoadingMore.value = true;
                              controller.page.value += 10;
                            }
                            controller.fetchContacts(controller.page.value, contactSearchValue.text, forceRefresh: true);
                            if (controller.page.value >= int.parse(totalPage.toString())) return false;
                          }
                          return false;
                        },
                        child: ListView(
                          padding: EdgeInsets.all(12),
                          children: [
                            ...data.map(
                              (item) {
                                return Container(
                                  padding: EdgeInsets.all(12),
                                  margin: EdgeInsets.only(bottom: 12),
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
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          customImageView(
                                            imageUrl: item.images ?? '',
                                            width: context.isTablet ? 70 : 55,
                                            height: context.isTablet ? 70 : 55,
                                            fit: BoxFit.fill,
                                            borderRadius: 12,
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
                                                    color: Colors.blue[700],
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  item.description ?? '',
                                                  style: TextStyle(
                                                    fontFamily: AppFontStyle().fontRegular,
                                                    fontSize: AppFontSize(context).subNormalSize,
                                                    color: AppTheme().textTheme,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 12),
                                      // Contact Info
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'tel'.tr,
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontRegular,
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).subNormalSize,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.tel ?? '',
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontMedium,
                                                color: Colors.blue,
                                                fontSize: AppFontSize(context).normalTextSize,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'mobile_tel'.tr,
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontRegular,
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).subNormalSize,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.mobile ?? '',
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontMedium,
                                                color: Colors.blue,
                                                fontSize: AppFontSize(context).normalTextSize,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'email_contact'.tr,
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontRegular,
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).subNormalSize,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.email ?? '',
                                              style: TextStyle(
                                                fontFamily: AppFontStyle().fontRegular,
                                                color: AppTheme().textTheme,
                                                fontSize: AppFontSize(context).normalTextSize,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(color: AppColor().secondaryText.withOpacity(0.3)),
                                      SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 20),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            GestureDetector(
                                              onTap: () => openFacebookLink(item.faceId.toString()),
                                              child: Icon(Icons.facebook_rounded, color: AppColor().infoColor),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                final email = item.email ?? '';
                                                final Uri emailLaunchUri = Uri(
                                                  scheme: 'mailto',
                                                  path: email,
                                                );
                                                launchUrl(emailLaunchUri);
                                              },
                                              child: Icon(Icons.email_rounded, color: AppColor().infoColor),
                                            ),
                                            GestureDetector(
                                              onTap: () => launchUrl(Uri.parse('tel:${item.mobile ?? ''}')),
                                              child: Icon(Icons.phone_in_talk_rounded, color: AppColor().infoColor),
                                            ),
                                            GestureDetector(
                                              onTap: () => launchUrl(Uri.parse(item.directions ?? '')),
                                              child: Icon(Icons.location_on_rounded, color: AppColor().infoColor),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                    ],
                                  ),
                                );
                              },
                            ),
                            // loading more
                            if (isLoadingMore.value) contactListLoading(2, context.isTablet),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget contactListLoading(int numCard, bool isTablet) {
  return SingleChildScrollView(
    // padding: EdgeInsets.all(12),
    child: Column(
      children: [
        ...List.generate(numCard, (index) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    shimmerLoadingWidget(width: isTablet ? 70 : 55, height: isTablet ? 70 : 55, borderRadius: 12),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          shimmerLoadingWidget(width: 200, height: 16, borderRadius: 12),
                          SizedBox(height: 8),
                          shimmerLoadingWidget(width: double.infinity, height: 10, borderRadius: 12),
                          SizedBox(height: 4),
                          shimmerLoadingWidget(width: 230, height: 10, borderRadius: 12),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    shimmerLoadingWidget(width: 60, height: 12, borderRadius: 12),
                    SizedBox(width: 12),
                    shimmerLoadingWidget(width: 130, height: 12, borderRadius: 12),
                  ],
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    shimmerLoadingWidget(width: 60, height: 12, borderRadius: 12),
                    SizedBox(width: 12),
                    shimmerLoadingWidget(width: 130, height: 12, borderRadius: 12),
                  ],
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    shimmerLoadingWidget(width: 60, height: 12, borderRadius: 12),
                    SizedBox(width: 12),
                    shimmerLoadingWidget(width: 130, height: 12, borderRadius: 12),
                  ],
                ),
                SizedBox(height: 6),
                Divider(color: AppColor().secondaryText.withOpacity(0.3)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      shimmerLoadingWidget(width: 60, height: 40, borderRadius: 10),
                      shimmerLoadingWidget(width: 60, height: 40, borderRadius: 10),
                      shimmerLoadingWidget(width: 60, height: 40, borderRadius: 10),
                      shimmerLoadingWidget(width: 60, height: 40, borderRadius: 10),
                    ],
                  ),
                )
              ],
            ),
          );
        })
      ],
    ),
  );
}
