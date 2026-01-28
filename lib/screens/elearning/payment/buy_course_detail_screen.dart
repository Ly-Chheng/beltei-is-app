import 'package:beltei_is_app/controllers/auth/get_profile_controller.dart';
import 'package:beltei_is_app/controllers/payments/payment_controller.dart';
import 'package:beltei_is_app/screens/more/terms_and_privacy_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/dashborder_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuyCourseDetailScreen extends StatefulWidget {
  final String courseTitle;
  final String duration;
  final String expriedDate;
  final String price;
  final int termId;
  final int gradeLevelId;
  const BuyCourseDetailScreen({
    super.key,
    required this.courseTitle,
    required this.duration,
    required this.expriedDate,
    required this.price,
    required this.termId,
    required this.gradeLevelId,
  });

  @override
  State<BuyCourseDetailScreen> createState() => _BuyCourseDetailScreenState();
}

class _BuyCourseDetailScreenState extends State<BuyCourseDetailScreen> {
  final paymentCon = Get.put(PaymentController());
  final _getProfileController = Get.put(GetProfileController());

  String selectPaymentMethod = 'abapay_khqr_deeplink';
  String selectPaymentTitle = 'ABA KHQR';
  RxBool isAcceptTerms = false.obs;
  RxBool payClicked = false.obs;

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: true, // Prevent default back behavior
        onPopInvoked: (didPop) async {
          if (didPop) return;
          paymentCon.onClose();
        },
        child: Scaffold(
            // APP BAR SECTION
            appBar: customAppBar(title: 'payment_details'.tr, context: context),

            // BODY SECTION
            body: Obx(() {
              final userProfile = _getProfileController.getProfile.value.data;

              return ListView(
                padding: EdgeInsets.all(10),
                children: [
                  // Payment Details
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme().cardTheme,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                          offset: Offset(2, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // username
                        spaceBetweenText(
                          context: context,
                          title: "username".tr,
                          value: userProfile != null ? userProfile.studentName ?? '' : '',
                        ),
                        SizedBox(height: 8),

                        // email / phone
                        spaceBetweenText(
                          context: context,
                          title: "email_phone".tr,
                          value: userProfile != null ? userProfile.phoneNumber ?? userProfile.email ?? '' : '',
                        ),
                        dashBorder(height: 30),

                        // price
                        spaceBetweenText(
                          context: context,
                          title: "courses".tr,
                          value: widget.courseTitle,
                        ),
                        SizedBox(height: 8),

                        // duration
                        spaceBetweenText(
                          context: context,
                          title: "duration".tr,
                          value: widget.duration,
                        ),
                        SizedBox(height: 8),

                        // expired date
                        spaceBetweenText(
                          context: context,
                          title: "expired_date".tr,
                          value: widget.expriedDate,
                        ),
                        SizedBox(height: 8),

                        // Route from pending display
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [],
                        ),

                        dashBorder(height: 30),
                        //* Final Total
                        spaceBetweenText(
                          context: context,
                          title: 'total'.tr,
                          value: '\$ ${widget.price}',
                          valueColor: AppColor().dangerColor,
                          finalPrice: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Payment Method Selection
                  Text(
                    'select_payment_method'.tr,
                    style: TextStyle(
                      fontFamily: AppFontStyle().fontMedium,
                      fontSize: AppFontSize(context).descriptionLargeSize,
                      color: AppTheme().textTheme,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Payment Method Selection
                  Column(
                    children: paymentCon.paymentMethods.asMap().entries.map((entry) {
                      int index = entry.key;
                      var method = entry.value;
                      return GestureDetector(
                        onTap: () => setState(() {
                          selectPaymentMethod = method['payment_method'];
                          selectPaymentTitle = method['title'];
                        }),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: EdgeInsets.only(left: 12, right: 10, top: 10, bottom: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: selectPaymentMethod == method['payment_method'] ? AppColor().infoColor.withOpacity(.08) : AppTheme().cardTheme,
                            border: Border.all(color: selectPaymentMethod == method['payment_method'] ? AppColor().infoColor.withOpacity(.5) : AppTheme().borderTheme, width: 1.5),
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
                                        method['icon'],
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
                                            method['title'],
                                            style: TextStyle(
                                              fontFamily: AppFontStyle().fontMedium,
                                              fontSize: AppFontSize(context).normalTextSize,
                                              color: AppTheme().textTheme,
                                            ),
                                          ),
                                          SizedBox(height: index == 1 ? 5 : 2),
                                          index == 1
                                              ? Image.asset('assets/images/payment/footercard.png', height: 12)
                                              : Text(
                                                  method['subtitle'],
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
                              selectPaymentMethod == method['payment_method']
                                  ? Icon(Icons.check_box, color: AppColor().infoColor, size: 24)
                                  : Icon(
                                      Icons.check_box_outline_blank,
                                      color: AppTheme().borderTheme,
                                      size: 24,
                                    )
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  // Accepted Terms and Conditions
                  Row(
                    children: [
                      Checkbox(
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        activeColor: AppColor().primaryColor,
                        value: isAcceptTerms.value,
                        onChanged: (value) => isAcceptTerms.value = value!,
                      ),
                      SizedBox(width: 5),
                      RichText(
                          text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${'have_read_and_agree'.tr} ',
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontMedium,
                              fontSize: AppFontSize(context).normalTextSize,
                              color: AppTheme().textTheme,
                            ),
                          ),
                          TextSpan(
                            text: 'terms_and_conditions'.tr,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.to(() => TermsAndPrivacyScreen(type: 'terms'));
                              },
                            style: TextStyle(fontFamily: AppFontStyle().fontMedium, fontSize: AppFontSize(context).normalTextSize, color: AppColor().primaryColor, decoration: TextDecoration.underline),
                          ),
                        ],
                      )),
                    ],
                  ),
                ],
              );
            }),

            // BOTTOM NAVIGATION BAR SECTION
            bottomNavigationBar: Obx(() {
              return Container(
                color: isAcceptTerms.value ? Color(0xFF0250CF) : AppTheme().disableDarkerTheme,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SafeArea(
                  child: GestureDetector(
                    onTap: () async {
                      if (payClicked.value) return; // prevent multiple click
                      if (!isAcceptTerms.value) return;
                      payClicked.value = true;

                      await paymentCon.coursePayNow(
                        termId: widget.termId,
                        gradeLevelId: widget.gradeLevelId,
                        paymentMethod: selectPaymentMethod,
                        amountPaid: widget.price,
                        context: context,
                        paymentTitle: selectPaymentTitle,
                      );

                      payClicked.value = false; // reset after finish
                    },
                    child: Container(
                      height: context.isTablet ? 60 : 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: isAcceptTerms.value ? AppColor().primaryColor : AppTheme().disableTheme,
                        border: Border(
                          top: BorderSide(
                            color: AppTheme().borderTheme,
                            width: 1,
                          ),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'paynow'.tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).descriptionLargeSize,
                          fontFamily: AppFontStyle().fontMedium,
                          color: AppColor().lightCard,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            })));
  }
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
        style: TextStyle(
          fontFamily: AppFontStyle().fontRegular,
          fontSize: finalPrice == true ? AppFontSize(context).descriptionLargeSize : AppFontSize(context).normalTextSize,
          color: AppColor().secondaryText,
        ),
      ),
      const SizedBox(width: 10),
      Flexible(
        child: Text(
          value,
          style: TextStyle(
            fontFamily: AppFontStyle().fontMedium,
            fontSize: finalPrice == true ? AppFontSize(context).descriptionLargeSize : AppFontSize(context).normalTextSize,
            color: valueColor ?? AppTheme().textTheme,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}
