import 'package:beltei_is_app/controllers/accounts/student/payment/student_payment_controller.dart';
import 'package:beltei_is_app/screens/accounts/student/payment/student_payment_history_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentPaymentScreen extends StatefulWidget {
  const StudentPaymentScreen({super.key});

  @override
  State<StudentPaymentScreen> createState() => _StudentPaymentScreenState();
}

class _StudentPaymentScreenState extends State<StudentPaymentScreen> {
  final _studentPayCon = Get.put(StudentPaymentController());

  @override
  void initState() {
    super.initState();
    _studentPayCon.fetchStudentPayment();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'tuitionfees'.tr, context: context),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Refined Warning Banner
            _buildWaringBanner(context),

            // 2. Section Title
            _buildSectionTitle(context),

            // 3. Modern List
            Obx(() {
              final data = _studentPayCon.studentPayment.value.data;
              final statusCode = _studentPayCon.studentPayment.value.code;
              final isLoading = _studentPayCon.isLoading.value;

              if (isLoading && data == null) return Expanded(child: loadingWidget(context));
              if (statusCode != 200 || data == null || data.isEmpty) return Expanded(child: _noPayment(context));

              return Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final stuItem = data[index];
                    return PaymentCard(
                      studentName: stuItem.studentName ?? '',
                      studentCode: stuItem.studentCode ?? '',
                      studentImage: stuItem.studentImage ?? '',
                      gradeLevel: stuItem.className ?? '',
                      amount: stuItem.invoiceAmount ?? '',
                      currency: stuItem.invoiceCurrency ?? '',
                    );
                  },
                ),
              );
            })
          ],
        ),
      ),
    );
  }

  // ===============================
  // WARNING BANNER
  // ===============================
  Widget _buildWaringBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline_rounded, color: Colors.orange.shade800, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "school_payment_warning".tr,
              style: TextStyle(
                fontFamily: AppFontStyle().fontRegular,
                fontSize: AppFontSize(context).subNormalSize,
                color: context.isDarkMode ? Colors.amber.withOpacity(0.7) : Colors.brown.shade700,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================
  // SECTION TITLE
  // ===============================
  Widget _buildSectionTitle(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "tuition_fees".tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontMedium,
              fontSize: AppFontSize(context).descriptionLargeSize,
              color: AppColor().primaryColor,
              letterSpacing: 0,
            ),
          ),
          _buildHistoryPaymentButton(context),
        ],
      ),
    );
  }

  // ===============================
  // BUTTON HISTORY PAYMENT
  // ===============================
  Widget _buildHistoryPaymentButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => Get.to(StudentPaymentHistoryScreen()),
      label: Text(
        "payment_history".tr,
        style: TextStyle(
          fontFamily: AppFontStyle().fontMedium,
          fontSize: AppFontSize(context).subNormalSize,
          color: AppColor().secondaryColor,
        ),
      ),
      icon: Icon(Icons.history_rounded, size: 18, color: AppColor().secondaryColor),
      iconAlignment: IconAlignment.start,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor().secondaryColor.withOpacity(0.1),
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ===============================
  // NO PAYMENT
  // ===============================
  Widget _noPayment(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/others/empty.png', width: 200),
          const SizedBox(height: 20),
          Text(
            "no_payment".tr,
            style: TextStyle(
              fontFamily: AppFontStyle().fontRegular,
              fontSize: AppFontSize(context).normalTextSize,
              color: AppColor().secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}

class PaymentCard extends StatelessWidget {
  final String studentName;
  final String studentCode;
  final String studentImage;
  final String gradeLevel;
  final String amount;
  final String currency;

  const PaymentCard({
    super.key,
    required this.gradeLevel,
    required this.amount,
    required this.studentName,
    required this.studentCode,
    required this.studentImage,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme().borderTheme, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top Section: Student Info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColor().primaryColor.withOpacity(0.1),
                  child: customImageView(imageUrl: studentImage, radius: 100),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        studentName,
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontMedium,
                          fontSize: AppFontSize(context).normalTextSize,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'ID: $studentCode',
                        style: TextStyle(
                          fontFamily: AppFontStyle().fontRegular,
                          fontSize: AppFontSize(context).smallSize,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                // Status Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "not_paid".tr,
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontSize: 11,
                      fontFamily: AppFontStyle().fontRegular,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Middle Section: Item Detail
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme().borderTheme.withOpacity(.8))),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gradeLevel,
                  style: TextStyle(
                    fontFamily: AppFontStyle().fontMedium,
                    fontSize: AppFontSize(context).subNormalSize,
                    color: AppTheme().textTheme,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 5, 8, 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    // color: AppColor().secondaryColor.withOpacity(0.05),
                    gradient: LinearGradient(
                      colors: [
                        AppColor().secondaryColor.withOpacity(0.08),
                        Colors.transparent,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "amount_to_paid".tr,
                            style: TextStyle(
                              fontFamily: AppFontStyle().fontRegular,
                              fontSize: AppFontSize(context).smallSize,
                              color: Colors.grey.shade500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "\$$amount",
                            style: TextStyle(
                              fontSize: AppFontSize(context).descriptionLargeSize,
                              color: AppColor().secondaryColor,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: () {},
                        label: Text(
                          "view_pre_invoice".tr,
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontMedium,
                            fontSize: AppFontSize(context).subNormalSize,
                            color: Colors.white,
                          ),
                        ),
                        icon: const Icon(Icons.keyboard_arrow_right_rounded, size: 18),
                        iconAlignment: IconAlignment.end,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor().secondaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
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
}
