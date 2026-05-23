import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/children_model.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/family_member_model.dart';
import 'package:beltei_is_app/screens/accounts/parent/profile/update_family_profile_screen.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';
import 'package:beltei_is_app/widgets/fullscreen_image_widget.dart';
import 'package:beltei_is_app/widgets/loading_widget.dart';
import 'package:beltei_is_app/widgets/no_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FamilyMemberScreen extends StatefulWidget {
  // final List<ChildrenData> children;
  const FamilyMemberScreen({super.key});

  @override
  State<FamilyMemberScreen> createState() => _FamilyMemberScreenState();
}

class _FamilyMemberScreenState extends State<FamilyMemberScreen> {
  final familyCon = Get.put(ProfileController());
  @override
  void initState() {
    super.initState();
    familyCon.fetchFamilyMember();
  }

  @override
  Widget build(BuildContext context) {
    final List<ChildrenData> childrenList = Get.arguments?['children_list'] ?? <ChildrenData>[];
    return Scaffold(
        appBar: customAppBar(title: 'family_profile'.tr, context: context),
        body: Obx(() {
          final members = familyCon.familyMember.value.data;
          final statusCode = familyCon.familyMember.value.code;
          final isLoading = familyCon.familyMemberIsloading.value;

          if (isLoading && members == null) return loadingWidget(context);
          if (statusCode != 200 || members == null || members.isEmpty) return noDataWidget(context);

          return RefreshIndicator(
            strokeWidth: 3,
            color: AppColor().primaryColor,
            onRefresh: () async {
              await familyCon.fetchFamilyMember();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: members.length,
              itemBuilder: (context, index) => _buildMemberFullCard(members[index], childrenList),
            ),
          );
        }));
  }

  // ===============================
  // BUILD MEMBER FULL CARD
  // ===============================
  Widget _buildMemberFullCard(Data data, List<ChildrenData> childrenList) {
    bool isStudent = data.memberType != 'family_mother' && data.memberType != 'family_father';
    final ChildrenData? matchedChild = childrenList.firstWhereOrNull(
      (child) => child.studentId.toString() == data.memberId.toString(),
    );
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.only(top: 20, bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme().cardTheme,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => showFullScreenImage(data.memberImage ?? '', ''),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [AppColor().primaryColor, Colors.blue.shade300]),
              ),
              child: customImageView(
                imageUrl: data.memberImage ?? '',
                radius: 100,
                fit: BoxFit.fill,
                width: 70,
                height: 70,
              ),
            ),
          ),
          const SizedBox(height: 5),
          if (!isStudent)
            TextButton(
              onPressed: () {
                Get.to(() => UpdateFamilyProfileScreen(familyMember: data));
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              child: Text('edit_profile'.tr,
                  style: TextStyle(
                    fontSize: AppFontSize(context).subNormalSize + 1,
                    color: AppColor().secondaryColor,
                    fontFamily: AppFontStyle().fontRegular,
                    letterSpacing: 0,
                  )),
            ),
          _rowItem(Icons.person, "name_in_khmer", data.memberNameKh),
          _rowItem(Icons.person_outline, "name_in_latin", data.memberNameEn),
          _rowItem(Icons.work, "occupation", data.memberOccupation),
          _rowItem(Icons.cake, "date_of_birth", data.memberDob),
          _rowItem(Icons.phone, "contact", "${data.memberContact}"),
          _rowItem(Icons.email, "email", data.memberEmail),
          _rowItem(Icons.card_membership, "national_id", data.memberNationalId),
          _rowItem(Icons.home, "address", data.memberAddress, isLast: !isStudent),
          if (isStudent) ...[
            _rowItem(Icons.school, "classroom", matchedChild?.className ?? ""),
            _rowItem(Icons.business, "campuses", data.campusName, isLast: true),
          ]
        ],
      ),
    );
  }

  // ===============================
  // BUILD TILE
  // ===============================
  Widget _rowItem(IconData icon, String label, dynamic value, {bool isLast = false}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColor().hoverPrimaryColor.withOpacity(.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColor().hoverPrimaryColor, size: 20),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label.tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).smallSize + 1,
                          color: Colors.grey,
                          fontFamily: AppFontStyle().fontRegular,
                          letterSpacing: 0,
                        )),
                    const SizedBox(height: 5),
                    Text(value.toString().isEmpty ? "---" : value.toString(),
                        style: TextStyle(
                          fontSize: AppFontSize(context).normalTextSize,
                          color: AppTheme().textTheme,
                          fontFamily: AppFontStyle().fontMedium,
                          letterSpacing: 0,
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Divider(height: 1, indent: 65, color: AppTheme().borderTheme),
          ),
      ],
    );
  }
}
