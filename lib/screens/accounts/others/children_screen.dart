import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildrenScreen extends StatelessWidget {
  const ChildrenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final childrenCon = Get.put(ProfileController());
    final globalCon = Get.put(GlobalController());

    return Scaffold(
        appBar: customAppBar(title: globalCon.menusLabel.value.tr, context: context),
        body: Obx(() {
          final children = childrenCon.children.value.data;
          final statusCode = childrenCon.children.value.code;
          final isLoading = childrenCon.isLoading.value;

          if (isLoading && children == null) return loadingWidget(context);
          if (statusCode != 200 || children == null || children.isEmpty) return noDataWidget(context);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "welcome_back".tr,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: AppFontSize(context).subNormalSize,
                      fontFamily: AppFontStyle().fontRegular,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "please_select_child".tr,
                    style: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(context).descriptionLargeSize - 1,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppFontStyle().fontMedium,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.start,
                children: [
                  ...children.map((item) {
                    return GestureDetector(
                      onTap: () {
                        globalCon.studentId.value = item.studentId ?? '';
                        globalCon.studentName.value = item.studentName ?? '';
                        globalCon.classId.value = item.classId ?? '';
                        Get.toNamed(globalCon.nextRoute.value, arguments: item);
                      },
                      child: SizedBox(
                        width: (MediaQuery.of(context).size.width - 44) / 2,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppTheme().cardTheme,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customImageView(imageUrl: item.studentImage ?? '', radius: 100, fit: BoxFit.fill, width: 50, height: 50),
                              const SizedBox(height: 12),
                              Text(item.studentNumber ?? '',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontFamily: AppFontStyle().fontRegular,
                                    fontSize: AppFontSize(Get.context!).smallSize + 1,
                                    letterSpacing: 0,
                                  )),
                              Text(
                                item.studentName ?? '',
                                style: TextStyle(
                                  fontFamily: AppFontStyle().fontBold,
                                  fontSize: AppFontSize(Get.context!).normalTextSize,
                                  letterSpacing: 0,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  })
                ],
              ),
            ],
          );
        }));
  }
}
