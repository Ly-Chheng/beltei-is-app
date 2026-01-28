import 'package:beltei_is_app/controllers/my_learning/purchase_history/purchase_history_detail_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/utils/fomat_date.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shimmer/shimmer.dart';

class PurchaseHistoryDetailScreen extends StatefulWidget {
  final int purchaseId;
  final bool isScholarship;
  const PurchaseHistoryDetailScreen({super.key, required this.purchaseId, required this.isScholarship});

  @override
  State<PurchaseHistoryDetailScreen> createState() => _PurchaseHistoryDetailScreenState();
}

class _PurchaseHistoryDetailScreenState extends State<PurchaseHistoryDetailScreen> {
  // manage controllers
  final _purchaseHistoryDetailController = Get.put(PurchaseHistoryDetailController());

  @override
  void initState() {
    super.initState();
    initializeDateFormatting();
    _purchaseHistoryDetailController.fetchPaymentHistoryDetail(widget.purchaseId, context);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      //* App Bar Section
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

      //* Body
      body: Obx(
        () {
          final data = _purchaseHistoryDetailController.paymentHistoryDetail.value.data;
          final isScholarship = data?.paymentMethod == 'Scholarship' ? true : false;
          final status = isScholarship ? 'scholarship'.tr : "${data?.status}".tr;
          return data == null
              ? purchaseDetailLoading(context, isTablet)
              : SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: AppTheme().cardTheme),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        rowItem(context, 'invoice_id'.tr, "#${data.invoice}", '', ''),
                        if (data.transactionId != '') rowItem(context, 'transaction_id'.tr, data.transactionId, '', ''),
                        rowItem(context, 'purchase_date'.tr, formatCreatedAt(data.purchasedAt ?? ''), '', ''),
                        if (!isScholarship) rowItem(context, 'payment_method'.tr, data.paymentMethod, '', ''),
                        rowItem(context, 'courses'.tr, data.title, '', ''),
                        rowItem(context, 'total_amount'.tr, data.totalAmount, 'currency', data.term ?? ''),
                        rowItem(context, 'purchase_status'.tr, status, 'status', '', isScholarship: widget.isScholarship),
                        const SizedBox(height: 20),
                        purchaseItemsList(context, data.subject),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}

// WIDGET FOR ROW ITEM (Invoice ID , Purchase Date...)
Widget rowItem(
  BuildContext context,
  String label,
  dynamic value,
  String additional,
  String terms, {
  bool isScholarship = false,
}) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: AppTheme().borderTheme.withOpacity(.7), width: 1)),
    ),
    child: Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label.tr,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: AppFontStyle().fontRegular,
              color: AppTheme().textTheme.withOpacity(.4),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isScholarship
                ? AppColor().warningColor10
                : additional == 'status'
                    ? AppColor().successColor.withOpacity(.08)
                    : Colors.transparent,
          ),
          child: Text(
            additional == 'currency' ? '\$ ${value.toString()} / $terms' : value,
            style: TextStyle(
              fontSize: AppFontSize(context).normalTextSize,
              fontFamily: additional == 'status' ? AppFontStyle().fontRegular : AppFontStyle().fontRegular,
              color: isScholarship
                  ? AppColor().warningColor
                  : additional == 'status'
                      ? AppColor().successColor
                      : AppTheme().textTheme,
            ),
          ),
        )
      ],
    ),
  );
}

// WIDGET FOR LIST PURCHASE ITEMS
Widget purchaseItemsList(BuildContext context, item) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'subject_included'.tr,
        style: TextStyle(
          fontSize: AppFontSize(context).descriptionLargeSize,
          fontFamily: AppFontStyle().fontBold,
          color: AppTheme().textTheme,
        ),
      ),
      SizedBox(height: 20),
      if (item == null || item.isEmpty)
        Text('no_data'.tr)
      else
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: [
            ...item.map((subject) {
              return Container(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppTheme().activeTheme,
                    border: Border.all(color: AppColor().infoColor.withOpacity(0.2), width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.menu_book_rounded, color: AppColor().infoColor, size: 21),
                      SizedBox(width: 5),
                      Flexible(
                        child: Text(subject.title ?? '',
                            style: TextStyle(
                              fontSize: AppFontSize(context).normalTextSize,
                              fontFamily: AppFontStyle().fontRegular,
                              color: AppTheme().textTheme,
                            )),
                      ),
                    ],
                  ));
            })
          ],
        )
    ],
  );
}

// LOADING WIDGET
Widget purchaseDetailLoading(BuildContext context, bool isTablet) {
  return Column(
    children: [
      Container(
        padding: EdgeInsets.all(isTablet ? 24 : 12),
        margin: EdgeInsets.all(isTablet ? 20 : 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppTheme().cardTheme,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ...List.generate(5, (int index) {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                // color: AppTheme().cardTheme,
                border: Border(bottom: BorderSide(color: AppTheme().borderTheme.withOpacity(.7), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon placeholder (circle)
                  Shimmer.fromColors(
                    baseColor: AppTheme().borderTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    child: Container(
                      width: 100,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Shimmer.fromColors(
                    baseColor: AppTheme().borderTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    child: Container(
                      width: index % 2 == 0 ? 120 : 80,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          SizedBox(height: 20),
          // title item list (Text)
          Shimmer.fromColors(
            baseColor: AppTheme().borderTheme,
            highlightColor: AppTheme().skeletonhighlightColorTheme,
            child: Container(
              width: 120,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 20),
          ...List.generate(3, (int index) {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    child: Container(
                      width: 70,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    flex: 1,
                    child: Shimmer.fromColors(
                      baseColor: AppTheme().skeletonbaseColorTheme,
                      highlightColor: AppTheme().skeletonhighlightColorTheme,
                      child: Container(
                        width: double.infinity,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Shimmer.fromColors(
                    baseColor: AppTheme().skeletonbaseColorTheme,
                    highlightColor: AppTheme().skeletonhighlightColorTheme,
                    child: Container(
                      width: 50,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            );
          })
        ]),
      ),
    ],
  );
}
