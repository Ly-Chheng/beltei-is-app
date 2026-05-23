import 'dart:ui';

import 'package:beltei_is_app/controllers/accounts/parent/wallet/parent_balance_controller.dart';
import 'package:beltei_is_app/controllers/accounts/parent/wallet/wallet_pin_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/wallet/parent_balance_model.dart';
import 'package:beltei_is_app/screens/accounts/parent/e_wallet/balance_history_screen.dart';
import 'package:beltei_is_app/screens/accounts/parent/e_wallet/topup/topup_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class EWalletScreen extends StatefulWidget {
  const EWalletScreen({super.key});

  @override
  State<EWalletScreen> createState() => _EWalletScreenState();
}

class _EWalletScreenState extends State<EWalletScreen> {
  final walletPinCon = Get.put(WalletPinController());
  final parentBalanceCon = Get.put(ParentBalanceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar(title: "e_wallet".tr, context: context),
        body: Obx(() {
          final data = parentBalanceCon.parentBalance.value.data;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMainBalanceCard(data?.family),
                const SizedBox(height: 25),
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme().cardTheme,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppTheme().borderTheme, width: 0.5),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor().primaryColor.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      _buildQuickAction(Icons.add_circle, "topup", Colors.blue, true),
                      const SizedBox(width: 10),
                      _buildQuickAction(Icons.history, "history", Colors.orangeAccent),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5),
                  child: Text(
                    "your_children".tr,
                    style: TextStyle(
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      fontFamily: AppFontStyle().fontMedium,
                      color: AppTheme().textTheme,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                _buildChildrenList(data?.student),
              ],
            ),
          );
        }));
  }

  // ===============================
  // WIDGETS BALANCE CARD
  // ===============================
  Widget _buildMainBalanceCard(Family? family) {
    return Obx(() {
      return Container(
        width: double.infinity,
        height: 180,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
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
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.6),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: customImageView(
                          imageUrl: family?.familyImage ?? '',
                          width: 38,
                          height: 38,
                          radius: 100,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            family?.familyName ?? '',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: AppFontSize(context).descriptionLargeSize,
                              fontFamily: AppFontStyle().fontMedium,
                              letterSpacing: 0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "ID: ${family?.familyCode ?? ''}",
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
                      // Simple minimalist logo or chip icon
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
                  const Spacer(),
                  Text(
                    "balance".tr,
                    style: TextStyle(
                      color: Colors.white.withOpacity(.5),
                      fontSize: AppFontSize(context).subNormalSize,
                      fontFamily: AppFontStyle().fontRegular,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      ImageFiltered(
                        imageFilter: walletPinCon.isHideBalance.value ? ImageFilter.blur(sigmaX: 10, sigmaY: 10) : ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "${family?.familyBalance}.00",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: AppFontSize(context).titleSize + 5,
                                fontFamily: AppFontStyle().fontMedium,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 7.0),
                              child: Text(
                                "${family?.currency}",
                                style: TextStyle(
                                  color: Colors.cyanAccent,
                                  fontSize: AppFontSize(context).smallSize + 1,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          walletPinCon.isHideBalance.value = !walletPinCon.isHideBalance.value;
                          GetStorage().write('hide_balance', walletPinCon.isHideBalance.value);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            walletPinCon.isHideBalance.value ? Icons.visibility_off : Icons.visibility,
                            color: Colors.white.withOpacity(0.7),
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  // ===============================
  // WIDGETS TOP UP & HISTORY
  // ===============================
  Widget _buildQuickAction(IconData icon, String label, Color color, [bool isPrimary = false]) {
    return Expanded(
      child: InkWell(
        onTap: () {
          isPrimary
              ? Get.to(() => TopUpWalletScreen(
                    title: label,
                    children: parentBalanceCon.parentBalance.value.data?.student ?? [],
                  ))
              : Get.to(() => TransactionHistoryScreen(
                    title: label,
                    children: parentBalanceCon.parentBalance.value.data?.student ?? [],
                  ));
        },
        child: Container(
          clipBehavior: Clip.antiAlias,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: BoxDecoration(
            color: isPrimary ? AppColor().primaryColor.withOpacity(.8) : AppColor().warningColor.withOpacity(.8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme().borderTheme, width: 0.5),
            boxShadow: [
              BoxShadow(
                color: isPrimary ? AppColor().primaryColor.withOpacity(.3) : AppColor().warningColor.withOpacity(.4),
                offset: const Offset(0, 1),
                blurRadius: 10,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  color: AppColor().lightCard.withOpacity(.7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: isPrimary ? AppColor().primaryColor : AppColor().warningColor, size: 22),
              ),
              const SizedBox(width: 12),
              Text(
                label.tr,
                style: TextStyle(
                  fontSize: AppFontSize(context).normalTextSize - 1,
                  fontFamily: AppFontStyle().fontMedium,
                  color: isPrimary ? AppColor().lightCard : AppColor().darkCard,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===============================
  // WIDGETS CHILDREN LIST
  // ===============================
  Widget _buildChildrenList(List<Children>? children) {
    if (children == null) return loadingWidget(context);

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: children.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final child = children[index];

        return Container(
          decoration: BoxDecoration(
            color: AppTheme().cardTheme,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: customImageView(imageUrl: child.studentImage ?? "", width: 45, height: 45, radius: 100),
                  ),
                  const SizedBox(width: 16),

                  // Info Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          child.studentName ?? '', // student name
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppFontSize(context).normalTextSize,
                            fontFamily: AppFontStyle().fontBold,
                            color: AppTheme().textTheme,
                            letterSpacing: 0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme().disableTheme.withOpacity(.4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "ID : ${child.studentCode ?? ''}", // student code
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: AppFontSize(context).subNormalSize - 1,
                              fontFamily: AppFontStyle().fontMedium,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            "${child.studentBalance ?? ''}.00 ", // student balance
                            style: TextStyle(
                              fontSize: AppFontSize(context).descriptionLargeSize,
                              fontFamily: AppFontStyle().fontBold,
                              color: child.studentBalance == "0" ? Colors.redAccent : const Color(0xFF27AE60),
                              letterSpacing: 0,
                            ),
                          ),
                          Text(
                            child.currencySymbol ?? '', // student currency symnbol
                            style: TextStyle(
                              color: child.studentBalance == "0" ? Colors.redAccent : const Color(0xFF27AE60),
                              fontSize: AppFontSize(context).normalTextSize,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "balance".tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).smallSize + 1,
                          color: Colors.grey.shade400,
                          fontFamily: AppFontStyle().fontRegular,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
