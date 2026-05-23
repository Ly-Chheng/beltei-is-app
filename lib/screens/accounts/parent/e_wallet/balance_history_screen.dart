import 'package:beltei_is_app/controllers/accounts/parent/wallet/parent_balance_controller.dart';
import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/wallet/parent_balance_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TransactionHistoryScreen extends StatefulWidget {
  final String title;
  final List<Children> children;
  const TransactionHistoryScreen({super.key, required this.title, required this.children});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final historyTranCon = Get.put(ParentBalanceController());

  @override
  void initState() {
    super.initState();
    historyTranCon.fetchHistroyTransaction("", 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: widget.title.tr, context: context, addShadow: false),
      body: Column(
        children: [
          widget.children.length > 1 ? _buildFilterSection() : const SizedBox(),
          Expanded(
            child: Obx(() {
              final data = historyTranCon.histroyTransaction.value.data;
              final statusCode = historyTranCon.histroyTransaction.value.code;
              final isLoading = historyTranCon.historyIsLoading.value;

              if (isLoading && data == null) return loadingWidget(context);
              if (statusCode != 200 || data == null || data.isEmpty) return noDataWidget(context);

              return ListView.builder(
                shrinkWrap: true,
                itemCount: data.length,
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 108, top: 10),
                itemBuilder: (context, index) {
                  final item = data[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDateHeader(item.date ?? ""), // example: Thursday 30 April, 2026
                      ...?item.items?.map((e) {
                        List<String> timeParts = (e.transactionDate ?? "").split(' ');
                        String timeOnly = timeParts.length >= 2 ? "${timeParts[timeParts.length - 2]} ${timeParts.last}" : "";

                        String rawName = e.toAccountName ?? "";
                        List<String> nameParts = rawName.trim().split(' ');
                        String lastName = nameParts.isNotEmpty ? nameParts.last : "";

                        return _buildTransactionItem(
                          title: e.transactionTitle ?? "",
                          subtitle: "$lastName · $timeOnly",
                          amount: e.amount ?? "",
                          currency: e.currency ?? "",
                          usdAmount: e.amountUsd ?? "",
                          isNegative: e.transactionType == "" ? true : false,
                        );
                      }),
                    ],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // ===============================
  Widget _buildFilterSection() {
    return Container(
      padding: const EdgeInsets.all(10),
      color: AppColor().primaryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 35,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.children.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _buildFilterChip("all".tr, "");
                }

                final child = widget.children[index - 1];
                return _buildFilterChip(child.studentName ?? "", child.studentId ?? "");
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String studentId) {
    final walletCon = Get.put(WalletPinController());
    final historyTranCon = Get.put(ParentBalanceController());

    return Obx(() {
      final isSelected = studentId == walletCon.filterChildId.value;
      return GestureDetector(
        onTap: () {
          walletCon.filterChildId.value = studentId;
          historyTranCon.fetchHistroyTransaction(walletCon.filterChildId.value, 1);
        },
        child: Container(
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          decoration: BoxDecoration(
            color: isSelected ? AppColor().hoverPrimaryColor : AppColor().lightCard.withOpacity(.1),
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontFamily: isSelected ? AppFontStyle().fontMedium : AppFontStyle().fontRegular,
              fontSize: AppFontSize(Get.context!).normalTextSize,
              letterSpacing: 0,
            ),
          ),
        ),
      );
    });
  }

  // ===============================
  Widget _buildDateHeader(String date) {
    String formattedDate;
    final String locale = Get.locale == const Locale('km', 'KM')
        ? 'km_KH'
        : Get.locale == const Locale('en', 'US')
            ? 'en_US'
            : 'zh_CN';

    try {
      DateTime parsedDate = DateFormat("MMM d, y", "en_US").parse(date);
      formattedDate = DateFormat('EEEE d MMMM, y', locale).format(parsedDate);
    } catch (e) {
      formattedDate = date;
    }

    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 4, right: 4, bottom: 16),
      child: Text(
        formattedDate,
        style: TextStyle(
          color: Colors.grey,
          fontFamily: AppFontStyle().fontRegular,
          fontSize: AppFontSize(Get.context!).normalTextSize,
          letterSpacing: 0,
        ),
      ),
    );
  }

  Widget _buildTransactionItem({
    required String title,
    required String subtitle,
    required String amount,
    required String currency,
    String? usdAmount,
    required bool isNegative,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isNegative ? Colors.orange[50] : Colors.blue[50],
            child: Icon(
              isNegative ? Icons.local_parking : Icons.account_balance_wallet,
              color: isNegative ? Colors.orange : Colors.blue,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      color: AppTheme().textTheme,
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(Get.context!).normalTextSize,
                      letterSpacing: 0,
                    )),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(
                      color: AppColor().secondaryText,
                      fontFamily: AppFontStyle().fontRegular,
                      fontSize: AppFontSize(Get.context!).subNormalSize,
                      letterSpacing: 0,
                    )),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${isNegative ? '' : '+'}$amount $currency",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: AppFontStyle().fontMedium,
                  fontSize: AppFontSize(Get.context!).normalTextSize,
                  letterSpacing: 0,
                  color: isNegative ? Colors.redAccent : Colors.green[700],
                ),
              ),
              if (usdAmount != null && usdAmount != "0.00")
                Text(
                  "≈ \$$usdAmount",
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontRegular,
                    fontSize: AppFontSize(Get.context!).subNormalSize - 1,
                    color: AppColor().secondaryText,
                    letterSpacing: 0,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
