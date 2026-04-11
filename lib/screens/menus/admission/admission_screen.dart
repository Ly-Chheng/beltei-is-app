import 'package:beltei_is_app/controllers/menus/admission/admission_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdmissionScreen extends StatefulWidget {
  const AdmissionScreen({super.key});

  @override
  State<AdmissionScreen> createState() => _AdmissionScreenState();
}

class _AdmissionScreenState extends State<AdmissionScreen> {
  final admissionCon = Get.put(AdmissionController());
  RxInt pagination = 15.obs;

  @override
  void initState() {
    Get.find<AdmissionController>().fetchAdmission();
    super.initState();
  }

  Future<void> _refresh() async {
    await Future.delayed(Duration(seconds: 2));
    await admissionCon.fetchAdmission(forceRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'admission'.tr, context: context),
      body: Obx(() {
        final controller = admissionCon;
        final data = admissionCon.admissionList.value.data;
        final statusCode = admissionCon.admissionList.value.code;
        if (controller.isLoading.value && data == null) {
          return loadingWidget(context);
        }

        if (statusCode == 404 || data == null || data.isEmpty) {
          return Expanded(child: noDataWidget(context));
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          backgroundColor: AppColor().primaryColor,
          color: AppColor().lightCard,
          strokeWidth: 3,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //* FAQ List
                ...data.map(
                  (items) {
                    return Container(
                      clipBehavior: Clip.antiAlias,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Get.isDarkMode ? AppColor().darkBackgroundColor.withOpacity(.3) : AppColor().lightBorder.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Get.isDarkMode ? Colors.black12 : Color(0xFF9DB2CE).withOpacity(0.2),
                            offset: Offset(2, 2),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: ExpansionTile(
                        initiallyExpanded: false,
                        textColor: AppColor().primaryColor,
                        iconColor: AppColor().primaryColor,
                        backgroundColor: AppTheme().cardTheme,
                        collapsedBackgroundColor: AppTheme().cardTheme,
                        collapsedShape: Border(),
                        shape: Border(),
                        tilePadding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                        title: Text(
                          items.title ?? '',
                          style: TextStyle(
                            fontFamily: AppFontStyle().fontMedium,
                            fontSize: AppFontSize(context).normalTextSize,
                          ),
                        ),
                        collapsedIconColor: AppColor().secondaryText,
                        children: [
                          Container(
                            alignment: Alignment.topLeft,
                            padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 16),
                            child: Text(
                              items.description ?? '',
                              style: TextStyle(
                                fontFamily: AppFontStyle().fontRegular,
                                fontSize: AppFontSize(context).normalTextSize,
                                color: AppTheme().textTheme,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        );
      }),
    );
  }
}
