import 'package:beltei_is_app/controllers/accounts/parent/payment/parent_payment_controller.dart';
import 'package:beltei_is_app/models/accounts/student/payment/student_payment_history_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ParentPaymentHistoryScreen extends StatefulWidget {
  const ParentPaymentHistoryScreen({super.key});

  @override
  State<ParentPaymentHistoryScreen> createState() => _ParentPaymentHistoryScreenState();
}

class _ParentPaymentHistoryScreenState extends State<ParentPaymentHistoryScreen> {
  final parentPaymentCon = Get.put(ParentPaymentController());

  @override
  void initState() {
    super.initState();
    parentPaymentCon.fetchStudentPaymentHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'payment_history'.tr, context: context),
      body: Obx(() {
        final data = parentPaymentCon.parentPaymentHistory.value.data;
        final statusCode = parentPaymentCon.parentPaymentHistory.value.code;
        final isLoading = parentPaymentCon.historyIsLoading.value;

        if (isLoading && data == null) return loadingWidget(context);
        if (statusCode != 200 || data == null || data.isEmpty) return noDataWidget(context);

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final invoice = data[index];
            return _buildHistoryCard(invoice);
          },
        );
      }),
    );
  }

  Widget _buildHistoryCard(Data invoice) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header: Invoice Number & Date
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${"invoice_id".tr}: ${invoice.invoiceNumber}",
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontMedium,
                        fontSize: 13,
                        color: AppTheme().textTheme,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      invoice.invoiceDate ?? "",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
                _buildStatusBadge(invoice.isPaid ?? false),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 0.5),

          // Body: Items Loop
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ...invoice.items!.map<Widget>((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Icon(Icons.menu_book_rounded, color: AppColor().secondaryColor, size: 20),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Stack(
                                  children: [
                                    // 1. The Scrollable Text
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      physics: const BouncingScrollPhysics(),
                                      child: Padding(
                                        padding: const EdgeInsets.only(right: 20),
                                        child: Text(
                                          item.itemDescription ?? "",
                                          style: TextStyle(
                                            fontFamily: AppFontStyle().fontRegular,
                                            fontSize: 13,
                                            color: AppColor().secondaryText,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                    ),

                                    // 2. The White Fade Overlay (Right side only)
                                    Positioned(
                                      top: 0,
                                      bottom: 0,
                                      right: 0,
                                      child: IgnorePointer(
                                        child: Container(
                                          width: 30,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                              colors: [
                                                AppTheme().cardTheme.withOpacity(0.5),
                                                AppTheme().cardTheme,
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "${item.itemCurrencySymbol}${item.itemAmount}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 12),

                // Total Section
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColor().primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "amount_paid".tr,
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontMedium,
                          color: AppColor().primaryColor,
                        ),
                      ),
                      Text(
                        "${invoice.invoiceCurrencySymbol}${invoice.invoiceAmount}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColor().primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(bool isPaid) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isPaid ? AppColor().successColor10 : AppColor().warningColor10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isPaid ? 'payment_paid'.tr : 'payment_waiting'.tr,
        style: TextStyle(
          color: isPaid ? Colors.green.shade700 : Colors.orange.shade500,
          fontSize: AppFontSize(context).subNormalSize,
          fontFamily: AppFontStyle().fontMedium,
        ),
      ),
    );
  }
}
