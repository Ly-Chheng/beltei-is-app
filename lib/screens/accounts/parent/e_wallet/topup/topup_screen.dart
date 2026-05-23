import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/wallet/parent_balance_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopUpWalletScreen extends StatefulWidget {
  final List<Children> children;
  final String title;
  const TopUpWalletScreen({super.key, required this.title, required this.children});

  @override
  State<TopUpWalletScreen> createState() => _TopUpWalletScreenState();
}

class _TopUpWalletScreenState extends State<TopUpWalletScreen> {
  final walletCon = Get.put(WalletPinController());
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();

  @override
  void initState() {
    // initail state
    super.initState();
    _amountController.text = walletCon.selectedAmount.value;
    if (widget.children.isNotEmpty && walletCon.selectedChildId.value.isEmpty) {
      walletCon.selectedChildId.value = widget.children.first.studentId ?? "";
    }
  }

  @override
  void dispose() {
    // reset data
    walletCon.selectedChildId.value = "";
    super.dispose();
  }

  Children get _currentChild {
    // get initail child
    if (widget.children.isEmpty) return Children();
    final selectedId = walletCon.selectedChildId.value;
    return widget.children.firstWhere(
      (child) => child.studentId == selectedId,
      orElse: () => widget.children.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: customAppBar(title: widget.title.tr, context: context), // app bar

        body: SingleChildScrollView(
          // body
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildMainBalanceCard(),
              const SizedBox(height: 20),
              _buildAmountSection(),
              const SizedBox(height: 24),
              _buildRemarkField(),
              const SizedBox(height: 40),
              _buildPaymentMethodSelector(),
            ],
          ),
        ), // body

        bottomNavigationBar: _buildSubmitButton(), // bottom button
      ),
    );
  }

  // ===============================
  // WIDGETS BALANCE CARD
  // ===============================
  Widget _buildMainBalanceCard() {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor().primaryColor,
            Color.fromARGB(255, 6, 57, 93),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E6090).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: 10,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor().secondaryColor.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            right: -40,
            bottom: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor().hoverPrimaryColor.withOpacity(0.05),
              ),
            ),
          ),

          // Card Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "4,000.00",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: AppFontSize(context).titleSize + 2,
                                fontFamily: AppFontStyle().fontMedium,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 7.0),
                              child: Text(
                                "KHR",
                                style: TextStyle(
                                  color: Colors.cyanAccent,
                                  fontSize: AppFontSize(context).smallSize + 1,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "balance".tr,
                          style: TextStyle(
                            color: Colors.white.withOpacity(.5),
                            fontSize: AppFontSize(context).subNormalSize,
                            fontFamily: AppFontStyle().fontRegular,
                            letterSpacing: 0,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.credit_card_rounded, color: Colors.cyanAccent, size: 20),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===============================
  // WIDGETS CHILD SELECTOR
  // ===============================
  Widget _buildChildSelector() {
    return Obx(() {
      final child = _currentChild;

      return GestureDetector(
        onTap: _showChildSelectionModal,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColor().primaryColor, AppColor().primaryColor],
            ),
          ),
          child: Row(
            children: [
              customImageView(imageUrl: child.studentImage ?? "", width: 40, height: 40, radius: 100),
              const SizedBox(width: 14),
              Text(child.studentName ?? 'Selected account',
                  style: TextStyle(
                    fontSize: AppFontSize(context).normalTextSize,
                    fontFamily: AppFontStyle().fontMedium,
                    color: AppColor().lightCard,
                    letterSpacing: 0,
                  )),
              const Spacer(),
              Icon(Icons.arrow_drop_down_rounded, size: 28, color: AppColor().lightBorder.withOpacity(.5)),
            ],
          ),
        ),
      );
    });
  }

  // ===============================
  // WIDGETS AMOUNT SECTION
  // ===============================
  Widget _buildAmountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildChildSelector(),
        const SizedBox(height: 20),
        Text(
          "topup_max".tr, // label for maximum amount
          style: TextStyle(
            fontSize: 12,
            fontFamily: AppFontStyle().fontRegular,
            color: AppTheme().textTheme,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
          decoration: BoxDecoration(
            color: AppColor().secondaryColor.withOpacity(.07),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  textAlign: TextAlign.right,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  cursorColor: AppColor().hoverPrimaryColor,
                  style: TextStyle(
                    fontSize: AppFontSize(context).titleSize + 5,
                    fontFamily: AppFontStyle().fontBold,
                    color: AppColor().secondaryColor,
                    height: 1.1,
                    letterSpacing: -1,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    hintText: "0.00 ",
                    hintStyle: TextStyle(color: AppColor().secondaryText.withOpacity(.5)),
                    suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      double? amount = double.tryParse(value);
                      if (amount != null && amount > 100) {
                        _amountController.text = "100";
                        _amountController.selection = TextSelection.fromPosition(
                          const TextPosition(offset: 3),
                        );
                      }
                    }
                    walletCon.selectedAmount.value = _amountController.text;
                  },
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  "dollars".tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).subTitleSize,
                    fontFamily: AppFontStyle().fontBold,
                    color: AppColor().hoverPrimaryColor,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'topup'.tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).normalTextSize,
              color: AppTheme().textTheme,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(() {
          final displayAmounts = ["1", "2.5", "5", "10", "20", "50"];
          final currentSelection = walletCon.selectedAmount.value;

          return GridView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayAmounts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
              childAspectRatio: 2.1,
            ),
            itemBuilder: (context, index) {
              final amount = displayAmounts[index];
              bool isSelected = currentSelection == amount;

              return InkWell(
                onTap: () {
                  walletCon.selectedAmount.value = amount;
                  _amountController.text = amount;
                },
                borderRadius: BorderRadius.circular(22),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColor().hoverPrimaryColor.withOpacity(.1) : AppTheme().cardTheme,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? AppColor().hoverPrimaryColor : AppTheme().disableTheme,
                      width: isSelected ? 1.5 : 0.6,
                    ),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: Text(
                      "$amount ${"dollars".tr}",
                      style: TextStyle(
                        fontSize: AppFontSize(context).descriptionLargeSize,
                        fontFamily: AppFontStyle().fontMedium,
                        color: isSelected ? AppColor().hoverPrimaryColor : AppTheme().textTheme,
                        letterSpacing: 0,
                        height: 0,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ],
    );
  }

  // ===============================
  // SHOW CHILD SELECTION MODAL
  // ===============================
  void _showChildSelectionModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme().cardTheme,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: AppTheme().textTheme.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'your_children'.tr,
                      style: TextStyle(
                        fontSize: AppFontSize(context).titleSize,
                        fontFamily: AppFontStyle().fontBold,
                        letterSpacing: -0.5, // Tighter tracking for modern look
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppTheme().textTheme.withOpacity(0.05),
                      child: Icon(Icons.close, size: 18, color: AppTheme().textTheme),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Obx(() {
                final selectedId = walletCon.selectedChildId.value;

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: widget.children.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final child = widget.children[index];
                    final isSelected = selectedId == child.studentId;

                    return Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: index == widget.children.length - 1 ? Colors.transparent : AppTheme().borderTheme,
                            width: index == widget.children.length - 1 ? 0 : 1,
                          ),
                        ),
                      ),
                      child: ListTile(
                        onTap: () {
                          walletCon.selectedChildId.value = child.studentId ?? "";
                          Navigator.of(context).pop();
                        },
                        dense: true,
                        visualDensity: const VisualDensity(horizontal: 0, vertical: -2),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                        leading: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              )
                            ],
                          ),
                          child: customImageView(imageUrl: child.studentImage ?? "", width: 38, height: 38, radius: 100),
                        ),
                        title: Text(
                          child.studentName ?? '', // student name
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontBold,
                            fontSize: 16,
                            color: AppTheme().textTheme,
                          ),
                        ),
                        subtitle: Text(
                          child.studentCode ?? '', // student code
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: 13,
                            color: AppTheme().textTheme.withOpacity(.5),
                          ),
                        ),
                        trailing: isSelected ? Icon(Icons.check_circle_rounded, color: AppColor().hoverPrimaryColor) : Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppTheme().textTheme.withOpacity(0.2)),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  // ===============================
  // WIDGETS REMARK FIELD
  // ===============================
  Widget _buildRemarkField() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme().borderTheme, width: 0.5),
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: _remarkController,
        cursorColor: AppColor().secondaryColor,
        maxLines: 3,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          isDense: true,
          prefixIconConstraints: const BoxConstraints(
            minWidth: 40,
            minHeight: 0,
          ),
          hintText: "remark_topup_here".tr,
          border: InputBorder.none,
          hintStyle: TextStyle(
            fontFamily: AppFontStyle().fontRegular,
            fontSize: AppFontSize(context).normalTextSize,
            color: Colors.grey,
            letterSpacing: 0,
          ),
        ),
        style: TextStyle(
          fontFamily: AppFontStyle().fontRegular,
          fontSize: AppFontSize(context).normalTextSize,
          color: AppTheme().textTheme,
          letterSpacing: 0,
        ),
      ),
    );
  }

  // ===============================
  // WIDGETS SUBMIT BUTTON
  // ===============================
  Widget _buildSubmitButton() {
    return Container(
        margin: EdgeInsets.only(left: 20, right: 20, top: 10, bottom: MediaQuery.of(context).viewPadding.bottom),
        padding: EdgeInsets.only(left: 24, right: 10, top: 12, bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme().cardTheme,
          border: Border(top: BorderSide(color: Colors.grey.shade100, width: 1)),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColor().secondaryColor.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 5), // Shadow goes UP
            ),
          ],
        ),
        child: Obx(() {
          return SizedBox(
            height: 60,
            child: GestureDetector(
              onTap: () {
                print("បន្ត");
              },
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "total_amount".tr,
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontRegular,
                            fontSize: AppFontSize(context).normalTextSize,
                            color: AppColor().secondaryText,
                            letterSpacing: 0,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              "${walletCon.selectedAmount.value} ${"dollars".tr} ",
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontBold,
                                fontSize: AppFontSize(context).subTitleSize,
                                color: AppTheme().textTheme,
                                letterSpacing: 0,
                              ),
                            ),
                            Text(
                              "≈ ${((double.tryParse(walletCon.selectedAmount.value) ?? 0) * 4100).toStringAsFixed(0)} ${"riel".tr}",
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppColor().secondaryColor,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    padding: const EdgeInsets.all(20),
                    icon: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColor().primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  )
                ],
              ),
            ),
          );
        }));
  }

  // ===============================
  // WIDGETS PAYMENT METHOD SELECTOR
  // ===============================
  Widget _buildPaymentMethodSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'select_payment_method'.tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).descriptionLargeSize,
              color: AppTheme().textTheme,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Payment Method Selection
        Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppTheme().cardTheme,
              ),
              child: Container(
                padding: EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppTheme().cardTheme,
                  border: Border.all(color: AppTheme().borderTheme.withOpacity(.7), width: 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          //* Icon
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              'assets/images/payment/aba_khqr.png',
                              height: 50,
                              width: 50,
                            ),
                          ),
                          const SizedBox(width: 12),
                          //* Title and Subtitle
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "ABA KHQR",
                                  style: TextStyle(
                                    fontFamily: AppFonts().fontEngMedium,
                                    fontSize: AppFontSize(context).normalTextSize,
                                    color: AppTheme().textTheme,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'scan_to_pay'.tr,
                                  style: TextStyle(
                                    fontFamily: AppFontStyle().fontRegular,
                                    fontSize: AppFontSize(context).subNormalSize,
                                    color: AppColor().secondaryText,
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
              ),
            ),
          ],
        ),
      ],
    );
  }
}
