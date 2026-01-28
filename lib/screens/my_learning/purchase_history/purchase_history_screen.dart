import 'package:beltei_is_app/controllers/my_learning/purchase_history/purchase_history_controller.dart';
import 'package:beltei_is_app/screens/my_learning/purchase_history/purchase_history_detail_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/utils/fomat_date.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shimmer/shimmer.dart';

class PurchasedScreen extends StatefulWidget {
  const PurchasedScreen({super.key});

  @override
  State<PurchasedScreen> createState() => _PurchasedScreenState();
}

class _PurchasedScreenState extends State<PurchasedScreen> {
  final RxInt _page = 100.obs;
  // manage controllers
  final _purchaseHistoryController = Get.put(PurchasedHistoryController());

  @override
  void initState() {
    super.initState();
    initializeDateFormatting();
    _purchaseHistoryController.fetchPaymentHistory(_page.value, context);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      // App Bar Section
      appBar: AppBar(
        backgroundColor: AppColor().primaryColor,
        automaticallyImplyLeading: true,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(
          'purchased'.tr,
          style: TextStyle(
            fontSize: AppFontSize(context).titleSize,
            fontFamily: AppFontStyle().fontMedium,
            color: AppColor().lightCard,
          ),
        ),
        iconTheme: IconThemeData(color: AppColor().lightCard),
      ),

      // Body
      body: Obx(() {
        final data = _purchaseHistoryController.paymentHistory.value.data;
        return data == null
            ? _purchaseHistoryController.paymentHistory.value.code == 404
                ? noDataWidget(context)
                : purchaseLoading(context, isTablet)
            : ListView.builder(
                itemCount: data.length,
                padding: EdgeInsets.all(isTablet ? 20 : 12),
                itemBuilder: (context, index) {
                  final purchase = data[index];
                  final isScholarship = purchase.paymentMethod == 'scholarship' ? true : false;
                  return GestureDetector(
                      // navigate to detail screen
                      onTap: () => Get.to(() => PurchaseHistoryDetailScreen(
                            purchaseId: purchase.paymentId!,
                            isScholarship: isScholarship,
                          )),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                        decoration: BoxDecoration(
                          color: AppTheme().cardTheme,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Leading icon
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColor().primaryColor.withOpacity(0.1),
                              ),
                              child: Icon(
                                Icons.receipt_rounded,
                                color: AppColor().primaryColor,
                                size: 28,
                              ),
                            ),

                            const SizedBox(width: 16),

                            // Title & date
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${"invoice".tr} #${purchase.invoice}",
                                    style: TextStyle(
                                      fontFamily: AppFontStyle().fontMedium,
                                      fontSize: AppFontSize(context).normalTextSize,
                                      color: AppTheme().textTheme,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    formatCreatedAt(purchase.createdAt!),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontFamily: AppFontStyle().fontRegular,
                                      fontSize: AppFontSize(context).smallSize,
                                      color: AppColor().secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 12),

                            // Status & amount
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: isScholarship ? AppColor().warningColor10 : AppColor().successColor10,
                                  ),
                                  child: Text(
                                    isScholarship ? 'scholarship'.tr : '${purchase.status}'.tr,
                                    style: TextStyle(
                                      fontFamily: AppFontStyle().fontRegular,
                                      fontSize: AppFontSize(context).subNormalSize,
                                      color: isScholarship ? AppColor().warningColor : AppColor().successColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                if (!isScholarship)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 5),
                                    child: Text(
                                      '- \$${double.parse(purchase.totalAmount!).toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontFamily: AppFontStyle().fontRegular,
                                        fontSize: AppFontSize(context).subNormalSize,
                                        color: AppTheme().textTheme,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ));
                },
              );
      }),
    );
  }
}

// LOADING WIDGET
Widget purchaseLoading(BuildContext context, bool isTablet) {
  return SingleChildScrollView(
    child: Padding(
      padding: EdgeInsets.all(isTablet ? 20 : 12),
      child: Column(
        children: [
          ...List.generate(10, (int index) {
            return Container(
              margin: EdgeInsets.only(bottom: 8),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppTheme().cardTheme,
                ),
                child: Row(
                  children: [
                    // Icon placeholder (circle)
                    Shimmer.fromColors(
                      baseColor: AppTheme().borderTheme,
                      highlightColor: AppTheme().skeletonhighlightColorTheme,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),

                    // 📝 Text placeholders
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Shimmer.fromColors(
                            baseColor: AppTheme().borderTheme,
                            highlightColor: AppTheme().skeletonhighlightColorTheme,
                            child: Container(
                              height: 16,
                              width: isTablet ? 240 : 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          Shimmer.fromColors(
                            baseColor: AppTheme().borderTheme,
                            highlightColor: AppTheme().skeletonhighlightColorTheme,
                            child: Container(
                              height: 10,
                              width: isTablet ? 120 : 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Shimmer.fromColors(
                          baseColor: AppTheme().borderTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          child: Container(
                            width: isTablet ? 70 : 60,
                            height: 16,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Shimmer.fromColors(
                          baseColor: AppTheme().borderTheme,
                          highlightColor: AppTheme().skeletonhighlightColorTheme,
                          child: Container(
                            width: isTablet ? 90 : 70,
                            height: 10,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          })
        ],
      ),
    ),
  );
}
