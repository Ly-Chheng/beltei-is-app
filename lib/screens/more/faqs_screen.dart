import 'package:beltei_is_app/controllers/more/faqs_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/collape_expand_widget.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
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

  final _searchController = TextEditingController();
  RxInt pagination = 1.obs;

  @override
  void initState() {
    Get.find<FaqsController>().fetchFAQs(pagination.value);
    _searchController.addListener(() => setState(() {}));
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    await faqsController.fetchFAQs(pagination.value);
  }

  String stripHtmlTags(String htmlText) {
    final RegExp exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: false);
    return htmlText.replaceAll(exp, '').trim();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return GestureDetector(
      child: Scaffold(
        //* App Bar Section
        appBar: customAppBar(
          title: 'faqs'.tr,
          context: context,
        ),

        //* Body Section
        body: Obx(() {
          final faqsData = faqsController.faqs.value.data;
          final statusCode = faqsController.faqs.value.code;

          if (faqsController.isLoading.value && faqsData == null) return loadingWidget(context);
          if (statusCode == 404 || faqsData == null || faqsData.isEmpty) return noDataWidget(context);

          return NotificationListener<ScrollEndNotification>(
              onNotification: (notification) {
                if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 100) {
                  if (!faqsController.isLoadingMore.value && faqsController.hasMore.value) {
                    pagination.value += 1;
                    faqsController.fetchFAQs(pagination.value);
                  }
                }
                return false;
              },
              child: RefreshIndicator(
                onRefresh: _refresh,
                backgroundColor: AppColor().primaryColor,
                color: AppColor().lightCard,
                strokeWidth: 3,
                child: Obx(() => ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      children: [
                        ...faqsData.map((faqItems) {
                          return collapeExpandWidget(
                            context: context,
                            title: "${faqItems.question}",
                            description: stripHtmlTags(faqItems.answer ?? ''),
                          );
                        }),
                        if (faqsController.isLoadingMore.value) faqLoading(isTablet, 2),
                        if (!faqsController.isLoadingMore.value) const SizedBox(height: 100),
                      ],
                    )),
              ));
        }),
      ),
    );
  }

  // PreferredSize appBarSearchBar(BuildContext context) {
  //   final isTablet = context.isTablet;
  //   return PreferredSize(
  //     preferredSize: Size.fromHeight(isTablet ? 70.0 : 55.0),
  //     child: Container(
  //       padding: const EdgeInsets.only(left: 15.0, right: 15, bottom: 10),
  //       height: 50,
  //       child: TextField(
  //         cursorColor: AppColor().lightCard,
  //         controller: _searchController,
  //         onChanged: (value) {
  //           pagination.value = 1; // reset page to 1
  //           faqsController.fetchFAQs(pagination.value);
  //         },
  //         decoration: InputDecoration(
  //             filled: true,
  //             fillColor: AppColor().lightCard.withOpacity(0.2),
  //             contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 1),
  //             prefixIcon: Padding(
  //               padding: const EdgeInsets.only(left: 12.0, right: 8.0),
  //               child: Icon(Icons.search, size: 24, color: AppColor().lightCard),
  //             ),
  //             hintText: 'search'.tr,
  //             hintStyle: TextStyle(
  //               fontFamily: AppFontStyle().fontRegular,
  //               fontSize: AppFontSize(context).normalTextSize,
  //               color: AppColor().lightCard.withOpacity(0.6),
  //             ),
  //             enabledBorder: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(100.0),
  //               borderSide: BorderSide(color: Colors.transparent, width: 1.0),
  //             ),
  //             focusedBorder: OutlineInputBorder(
  //               borderRadius: BorderRadius.circular(100.0),
  //               borderSide: BorderSide(color: Colors.transparent, width: 1.0),
  //             ),
  //             suffixIcon: _searchController.text.isNotEmpty
  //                 ? IconButton(
  //                     padding: EdgeInsets.all(10),
  //                     icon: Icon(Icons.cancel, color: AppColor().lightCard),
  //                     onPressed: () {
  //                       _searchController.clear();
  //                       faqsController.fetchFAQs(1);
  //                     },
  //                   )
  //                 : null),
  //         style: TextStyle(
  //           fontSize: 14,
  //           fontFamily: AppFontStyle().fontRegular,
  //           color: AppColor().lightCard,
  //         ),
  //       ),
  //     ),
  //   );
  // }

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
}
