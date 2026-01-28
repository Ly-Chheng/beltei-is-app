// MODAL SUCESS PAY
import 'package:beltei_is_app/controllers/payments/payment_controller.dart';
import 'package:beltei_is_app/screens/bottomNavigation/bottom_navigation_bar.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_text_button.dart';
import 'package:beltei_is_app/widgets/dashborder_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

Future showPaymentModal(
  BuildContext context,
  String paymentMethod,
  String amountPaid,
  String statusPayment,
  int transactionId,
) {
  final paymentCon = Get.put(PaymentController());
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true, // use for fullscreen
    isDismissible: false,
    enableDrag: false,
    constraints: BoxConstraints.expand(),
    builder: (context) {
      return Scaffold(
        body: Container(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.05,
            right: MediaQuery.of(context).size.width * 0.05,
            top: MediaQuery.of(context).size.width * (statusPayment == 'success' ? 0.1 : 0.2),
            bottom: MediaQuery.of(context).size.width * (statusPayment == 'success' ? 0.05 : 0.2),
          ),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                getStatusGradient(statusPayment),
                AppTheme().disableTheme,
                AppTheme().cardTheme,
                AppTheme().cardTheme,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                //* Success Animation
                Center(
                  child: Lottie.asset(
                    getStatusIcon(statusPayment),
                    repeat: true,
                    reverse: true,
                    animate: true,
                    width: 180,
                    height: 180,
                  ),
                ),
                const SizedBox(height: 24),
                //* Success Message
                Text(
                  getStatusTitle(statusPayment),
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontMedium,
                    fontSize: AppFontSize(context).titleSize + 4,
                    color: AppTheme().textTheme,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  getStatusDescription(statusPayment),
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontRegular,
                    fontSize: AppFontSize(context).normalTextSize,
                    color: AppColor().secondaryText,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                //* Transaction Details
                if (statusPayment == 'success')
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColor().lightCard,
                      borderRadius: BorderRadius.circular(10),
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
                        Text(
                          'transaction_details'.tr,
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontMedium,
                            fontSize: AppFontSize(context).titleSize,
                            color: AppColor().lightText,
                          ),
                        ),
                        dashBorder(height: 30),
                        // Transaction ID
                        spaceBetweenText(context: context, title: 'transaction_id'.tr, value: transactionId.toString(), valueColor: AppColor().lightText),
                        const SizedBox(height: 8),
                        // Amount Paid
                        spaceBetweenText(context: context, title: 'amount_paid'.tr, value: '$amountPaid USD', valueColor: AppColor().lightText),
                        const SizedBox(height: 8),
                        // Payment Method
                        spaceBetweenText(context: context, title: 'payment_method'.tr, value: paymentMethod, valueColor: AppColor().lightText),
                        const SizedBox(height: 8),
                        // Date and Time
                        // spaceBetweenText(context: context, title: 'date_time'.tr, value: dateTime, valueColor: AppColor().lightText),
                      ],
                    ),
                  ),
                // const SizedBox(height: 32),
                //* Continue Button
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          color: getStatusGradient(statusPayment).withOpacity(.6),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SafeArea(
            child: customTextButton(
              onPressed: () {
                statusPayment == 'success'
                    ? Get.offAll(
                        () => BottomNavigationBarScreen(
                          initialIndex: 1,
                          openDirectly: true,
                          screen: 'my_course',
                        ),
                      )
                    : statusPayment == 'timeout'
                        ? {
                            paymentCon.startPolling(transactionId, Get.context!, paymentMethod, amountPaid),
                            Get.back(),
                            Get.back(),
                          }
                        : {
                            Get.back(),
                            Get.back(),
                          };
              },
              context: context,
              title: 'continue'.tr,
              borderRadius: 0,
              backgroundColor: getStatusGradient(statusPayment),
              titleColor: AppColor().lightCard,
            ),
          ),
        ),
      );
    },
  );
}

// SPACE BETWEEN TEXT
Row spaceBetweenText({
  required String title,
  required String value,
  required BuildContext context,
  Color? valueColor,
  bool? finalPrice = false,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontFamily: AppFontStyle().fontRegular,
          fontSize: finalPrice == true ? AppFontSize(context).descriptionLargeSize : AppFontSize(context).normalTextSize,
          color: AppColor().secondaryText,
        ),
      ),
      SizedBox(width: 10),
      Expanded(
        child: Text(
          value,
          maxLines: 1,
          textAlign: TextAlign.right,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            fontSize: finalPrice == true ? AppFontSize(context).descriptionLargeSize : AppFontSize(context).normalTextSize,
            color: valueColor ?? AppTheme().textTheme,
          ),
        ),
      ),
    ],
  );
}

String getStatusTitle(String status) {
  switch (status) {
    case 'success':
      return 'payment_successful'.tr; // "Payment Successful"
    case 'fail':
      return 'payment_failed'.tr; // "Payment Failed"
    case 'timeout':
      return 'payment_timeout'.tr; // "Payment Timeout"
    default:
      return 'payment_failed'.tr;
  }
}

String getStatusDescription(String status) {
  switch (status) {
    case 'success':
      return 'thank_you_for_your_payment'.tr;
    case 'fail':
      return 'payment_failed_description'.tr;
    case 'timeout':
      return 'payment_timeout_description'.tr;
    default:
      return 'payment_failed_description'.tr;
  }
}

Color getStatusGradient(String status) {
  switch (status) {
    case 'success':
      return Color(0xFF00C9A4);
    case 'fail':
      return AppColor().dangerColor;
    case 'timeout':
      return AppColor().warningColor;
    default:
      return AppColor().dangerColor;
  }
}

String getStatusIcon(String status) {
  switch (status) {
    case 'success':
      return 'assets/images/payment/success_icon.json';
    case 'fail':
      return 'assets/images/payment/fail.json';
    case 'timeout':
      return 'assets/images/payment/timeout.json';
    default:
      return 'assets/images/payment/fail.json';
  }
}
