import 'package:beltei_is_app/controllers/custom_controller.dart';
import 'package:beltei_is_app/controllers/more/faqs_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class FAQsScreen extends StatefulWidget implements PreferredSizeWidget {
  const FAQsScreen({super.key});

  @override
  State<FAQsScreen> createState() => _FAQsScreenState();

  @override
  Size get preferredSize => const Size.fromHeight(70.0);
}

class _FAQsScreenState extends State<FAQsScreen> {
  final faqsController = Get.put(FaqsController());
  final _categoriesControllerCustom = Get.put(CustomController());

  final _searchController = TextEditingController();
  RxInt pagination = 15.obs;

  @override
  void initState() {
    faqsController.fetchFAQs('', pagination.value);
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    await faqsController.fetchFAQs(_searchController.text, pagination.value);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return GestureDetector(
      child: Scaffold(
        //* App Bar Section
        appBar: AppBar(
          backgroundColor: AppColor().primaryColor,
          automaticallyImplyLeading: true,
          scrolledUnderElevation: 0,
          centerTitle: false,
          title: Text(
            'faqs'.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).titleSize,
              fontFamily: AppFontStyle().fontMedium,
              color: AppColor().lightCard,
            ),
          ),
          iconTheme: IconThemeData(color: AppColor().lightCard),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(isTablet ? 70.0 : 60.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
              child: TextField(
                cursorColor: AppColor().lightCard,
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchController.text = value;
                  });
                  if (value.isNotEmpty) {
                    faqsController.fetchFAQs(value, pagination.value);
                  } else {
                    faqsController.fetchFAQs('', pagination.value);
                    setState(() {
                      _searchController.text = '';
                    });
                  }
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColor().lightCard.withOpacity(0.2),
                  contentPadding: EdgeInsets.all(8),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 12.0, right: 8.0),
                    child: Icon(
                      Icons.search,
                      size: 24,
                      color: AppColor().lightCard,
                    ),
                  ),
                  hintText: 'search'.tr,
                  hintStyle: TextStyle(
                    fontFamily: AppFontStyle().fontRegular,
                    fontSize: AppFontSize(context).normalTextSize,
                    color: AppColor().lightCard.withOpacity(0.6),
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
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          padding: EdgeInsets.all(10),
                          icon: Icon(
                            Icons.cancel,
                            color: AppColor().lightCard,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchController.text = '';
                            });
                          },
                        )
                      : null,
                ),
                // suffixIcon: IconButton(
                //   padding: EdgeInsets.all(10),
                //   icon: Icon(
                //     Icons.cancel,
                //     color: AppColor().lightCard,
                //   ),
                //   onPressed: () {},
                // )),
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: AppFontStyle().fontRegular,
                  color: AppColor().lightCard,
                ),
              ),
            ),
          ),
        ),

        //* Body Section
        body: Obx(() {
          final faqsData = faqsController.faqs.value.data;
          final statusCode = faqsController.faqs.value.code;
          if (faqsData == null) {
            if (statusCode == 404) {
              return noDataWidget(context);
            }
            return faqLoading(isTablet, 10);
          }
          return NotificationListener<ScrollEndNotification>(
              onNotification: (notification) {
                if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                  if (pagination.value >= int.parse(faqsController.faqs.value.meta!.total.toString())) {
                    _categoriesControllerCustom.isLoadingMore.value = false;
                  } else {
                    pagination.value += 5;
                    _categoriesControllerCustom.isLoadingMore.value = true;
                  }
                  faqsController.fetchFAQs(_searchController.text, pagination.value);
                }
                return false;
              },
              child: RefreshIndicator(
                onRefresh: _refresh,
                backgroundColor: AppColor().primaryColor,
                color: AppColor().lightCard,
                strokeWidth: 3,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //* FAQ List
                      ...faqsData.map(
                        (faqItems) {
                          return Container(
                            clipBehavior: Clip.antiAlias,
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                                  offset: Offset(2, 2),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: ExpansionTile(
                              initiallyExpanded: false,
                              textColor: AppColor().primaryColor,
                              iconColor: AppColor().primaryColor,
                              backgroundColor: AppTheme().cardTheme,
                              collapsedBackgroundColor: AppTheme().cardTheme,
                              collapsedShape: Border(),
                              shape: Border(),
                              tilePadding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                              title: Text(
                                faqItems.question ?? '',
                                style: TextStyle(
                                  fontFamily: AppFontStyle().fontMedium,
                                  fontSize: AppFontSize(context).normalTextSize,
                                ),
                              ),
                              collapsedIconColor: AppColor().secondaryText,
                              children: [
                                Container(
                                  alignment: Alignment.topLeft,
                                  padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 16),
                                  child: Text(
                                    faqItems.answer ?? '',
                                    style: TextStyle(
                                      fontFamily: AppFontStyle().fontRegular,
                                      fontSize: AppFontSize(context).normalTextSize,
                                      color: AppTheme().textTheme,
                                      height: 1.5,
                                    ),
                                    textAlign: TextAlign.left,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      // const SizedBox(height: 32),
                      if (_categoriesControllerCustom.isLoadingMore.value) faqLoading(isTablet, 2),
                    ],
                  ),
                ),
              ));
        }),
      ),
    );
  }
}

Widget faqLoading(bool isTablet, int numberCardLoading) {
  return SingleChildScrollView(
    child: Padding(
      padding: EdgeInsets.all(numberCardLoading > 2 ? 20.0 : 0),
      child: Column(
        children: [
          ...List.generate(
            numberCardLoading,
            (int index) {
              return Shimmer.fromColors(
                baseColor: AppTheme().skeletonbaseColorTheme,
                highlightColor: AppTheme().skeletonhighlightColorTheme,
                enabled: true,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  width: double.infinity,
                  height: isTablet ? 75 : 65,
                  decoration: BoxDecoration(
                    color: AppTheme().disableTheme,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
          )
        ],
      ),
    ),
  );
}
