import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/controllers/global/global_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/children_model.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/profile_progress_model.dart';
import 'package:beltei_is_app/screens/accounts/parent/profile/family_member_screen.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';

class ParentProfileScreen extends StatefulWidget {
  const ParentProfileScreen({super.key});

  @override
  State<ParentProfileScreen> createState() => _ParentProfileScreenState();
}

class _ParentProfileScreenState extends State<ParentProfileScreen> {
  final parentProfileCon = Get.put(ProfileController());
  final globalCon = Get.put(GlobalController());

  @override
  void initState() {
    super.initState();
    parentProfileCon.fetchChildren();
    parentProfileCon.fetchProfileProgress();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar(title: 'family_profile'.tr, context: context),
        body: Obx(() {
          final profileProgress = parentProfileCon.profileProgress.value.data;
          final children = parentProfileCon.children.value.data;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader("parent".tr, idCard: globalCon.parentId.value),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildParentBentoTile("father".tr, globalCon.fatherName.value, globalCon.fatherImage.value)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildParentBentoTile("mother".tr, globalCon.motherName.value, globalCon.motherImage.value)),
                  ],
                ),
                const SizedBox(height: 16),
                _buildFamilyIDCard(profileProgress, children ?? <ChildrenData>[]),
                const SizedBox(height: 16),
                _buildSectionHeader("your_children".tr),
                const SizedBox(height: 12),
                _buildStudentBentoCard(children)
              ],
            ),
          );
        }));
  }

  // ===============================
  // BUILD PROFILE PROGRESS CARD
  // ===============================
  Widget _buildFamilyIDCard(Data? progressItem, List<ChildrenData> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme().borderTheme, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColor().hoverPrimaryColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.verified_user_rounded,
                  color: AppColor().hoverPrimaryColor,
                  size: 18,
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'your_profile_progress'.tr,
                    style: TextStyle(
                      color: AppTheme().textTheme,
                      fontSize: AppFontSize(Get.context!).normalTextSize,
                      fontFamily: AppFontStyle().fontBold,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'please_fill_profile'.tr,
                    style: TextStyle(
                      color: AppColor().secondaryText,
                      fontSize: AppFontSize(Get.context!).subNormalSize - 1,
                      fontFamily: AppFontStyle().fontRegular,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: LinearProgressIndicator(
              value: progressItem == null ? 0 : (progressItem.progress ?? 0) / 100,
              backgroundColor: AppColor().hoverPrimaryColor.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(AppColor().hoverPrimaryColor),
              borderRadius: BorderRadius.circular(100),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              Get.to(
                () => const FamilyMemberScreen(), // Keep this clean and empty
                arguments: {
                  'children_list': children, // Pass the whole array here!
                },
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColor().secondaryColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColor().secondaryColor.withOpacity(0.08)),
              ),
              child: Text(
                "update_profile".tr,
                style: TextStyle(
                  fontFamily: AppFontStyle().fontBold,
                  fontSize: AppFontSize(Get.context!).normalTextSize - 1,
                  color: AppColor().secondaryColor,
                  letterSpacing: 0,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
        ],
      ),
    );
  }

  // ===============================
  // BUILD PARENT CARD
  // ===============================
  Widget _buildParentBentoTile(String role, String name, String img) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customImageView(imageUrl: img, radius: 100, fit: BoxFit.fill, width: 50, height: 50),
          const SizedBox(height: 12),
          Text(role,
              style: TextStyle(
                color: Colors.grey,
                fontFamily: AppFontStyle().fontRegular,
                fontSize: AppFontSize(Get.context!).smallSize + 1,
                letterSpacing: 0,
              )),
          Text(
            name,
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
    );
  }

  // ===============================
  // BUILD CHILDREN CARD
  // ===============================
  Widget _buildStudentBentoCard(List<ChildrenData>? children) {
    final isloading = parentProfileCon.childIsloading.value;
    final statusCode = parentProfileCon.children.value.code;

    if (isloading && children == null) {
      return Padding(
        padding: const EdgeInsets.only(top: 30.0),
        child: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColor().primaryColor),
            strokeWidth: 5,
            backgroundColor: AppColor().lightBackgroundColor,
          ),
        ),
      );
    }
    if (statusCode != 200 || children == null || children.isEmpty) return noDataWidget(context);

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.start,
      children: [
        ...children.map((item) {
          return SizedBox(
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
          );
        })
      ],
    );
  }

  // ===============================
  // BUILD SECTION HEADER
  // ===============================
  Widget _buildSectionHeader(String title, {String idCard = ''}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: AppFontStyle().fontBold,
            fontSize: AppFontSize(Get.context!).descriptionLargeSize,
            color: AppTheme().textTheme,
            letterSpacing: 0,
          ),
        ),
        if (idCard.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColor().secondaryColor.withOpacity(.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "ID : $idCard",
              style: TextStyle(
                fontSize: AppFontSize(Get.context!).subNormalSize - 1,
                fontWeight: FontWeight.w600,
                color: AppColor().secondaryColor,
                letterSpacing: 0,
              ),
            ),
          ),
      ],
    );
  }
}
