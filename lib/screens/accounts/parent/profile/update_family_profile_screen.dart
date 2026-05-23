import 'dart:io';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:beltei_is_app/controllers/accounts/profile/profile_controller.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/family_member_model.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_appbar_widget.dart';
import 'package:beltei_is_app/widgets/custom_view_image.dart';

class UpdateFamilyProfileScreen extends StatefulWidget {
  final Data familyMember;
  const UpdateFamilyProfileScreen({super.key, required this.familyMember});

  @override
  State<UpdateFamilyProfileScreen> createState() => _UpdateFamilyProfileScreenState();
}

class _UpdateFamilyProfileScreenState extends State<UpdateFamilyProfileScreen> {
  final familyCon = Get.find<ProfileController>();

  late TextEditingController nameKhCon, nameEnCon, occupationCon, dobCon, contactCon, emailCon, nationalIdCon, provinceCon, districtCon, communeCon, villageCon;

  File? _imageFile;
  bool isChanged = false;

  @override
  void initState() {
    super.initState();

    nameKhCon = TextEditingController(text: widget.familyMember.memberNameKh);
    nameEnCon = TextEditingController(text: widget.familyMember.memberNameEn);
    occupationCon = TextEditingController(text: widget.familyMember.memberOccupation);
    dobCon = TextEditingController(text: widget.familyMember.memberDob);
    contactCon = TextEditingController(text: widget.familyMember.memberContact);
    emailCon = TextEditingController(text: widget.familyMember.memberEmail);
    nationalIdCon = TextEditingController(text: widget.familyMember.memberNationalId);
    provinceCon = TextEditingController(text: widget.familyMember.memberProvince);
    districtCon = TextEditingController(text: widget.familyMember.memberDistrict);
    communeCon = TextEditingController(text: widget.familyMember.memberCommune);
    villageCon = TextEditingController(text: widget.familyMember.memberVillage);
    // ស្ដាប់ការប្រែប្រួលដើម្បី Enable/Disable Button
    for (var con in [nameKhCon, nameEnCon, occupationCon, dobCon, contactCon, emailCon, nationalIdCon, provinceCon, districtCon, communeCon, villageCon]) {
      con.addListener(_checkIfChanged);
    }
  }

  void _checkIfChanged() {
    final bool hasTextChanged = nameKhCon.text != widget.familyMember.memberNameKh ||
        nameEnCon.text != widget.familyMember.memberNameEn ||
        occupationCon.text != widget.familyMember.memberOccupation ||
        dobCon.text != widget.familyMember.memberDob ||
        contactCon.text != widget.familyMember.memberContact ||
        emailCon.text != widget.familyMember.memberEmail ||
        nationalIdCon.text != widget.familyMember.memberNationalId ||
        provinceCon.text != widget.familyMember.memberProvince ||
        districtCon.text != widget.familyMember.memberDistrict ||
        communeCon.text != widget.familyMember.memberCommune ||
        villageCon.text != widget.familyMember.memberVillage;

    setState(() {
      isChanged = hasTextChanged || _imageFile != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'update_profile'.tr, context: context, actions: [
        _buildUpdateActionButton(),
      ]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // --- រូបភាព Profile ---
            _buildProfileImage(),
            const SizedBox(height: 20),

            // --- ផ្នែកព័ត៌មាន (UI តាម Screenshot) ---
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              decoration: BoxDecoration(
                color: AppTheme().cardTheme,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildInputRow(Icons.person_outline, "name_in_khmer", nameKhCon),
                  _buildInputRow(Icons.translate, "name_in_latin", nameEnCon),
                  _buildInputRow(Icons.work_outline, "occupation", occupationCon),
                  _buildInputRow(Icons.calendar_today_outlined, "date_of_birth", dobCon, isDob: true),
                  _buildInputRow(Icons.phone_android_outlined, "contact", contactCon),
                  _buildInputRow(Icons.alternate_email, "email", emailCon),
                  _buildInputRow(Icons.badge_outlined, "national_id", nationalIdCon, isNationalId: true),
                  _buildInputRow(Icons.map_outlined, "province_city", provinceCon),
                  _buildInputRow(Icons.location_city_outlined, "district", districtCon),
                  _buildInputRow(Icons.directions_outlined, "commune", communeCon),
                  _buildInputRow(Icons.home_work_outlined, "village", villageCon, isLast: true),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // UI សម្រាប់ជួរ Input នីមួយៗ (តាម Screenshot ទី១)
  Widget _buildInputRow(
    IconData icon,
    String label,
    TextEditingController controller, {
    bool isLast = false,
    bool isDob = false,
    bool isNationalId = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColor().hoverPrimaryColor.withOpacity(.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColor().hoverPrimaryColor, size: 22),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label.tr,
                        style: TextStyle(
                          fontSize: AppFontSize(context).subNormalSize,
                          color: Colors.grey,
                          fontFamily: AppFontStyle().fontRegular,
                          letterSpacing: 0,
                        )),
                    TextField(
                      controller: controller,
                      enabled: isDob || isNationalId ? false : true,
                      cursorColor: AppColor().primaryColor,
                      style: TextStyle(
                        fontSize: AppFontSize(context).normalTextSize,
                        color: isDob || isNationalId ? AppColor().secondaryText : AppTheme().textTheme,
                        fontFamily: AppFontStyle().fontMedium,
                        letterSpacing: 0,
                      ),
                      decoration: const InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 5),
                        border: InputBorder.none,
                      ),
                    ),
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

  Widget _buildProfileImage() {
    return Center(
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [AppColor().primaryColor, Colors.blue.shade300]),
            ),
            child: _imageFile != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.file(
                      _imageFile!,
                      width: 100,
                      height: 100,
                      fit: BoxFit.fill,
                    ))
                : customImageView(
                    imageUrl: widget.familyMember.memberImage ?? '',
                    radius: 100,
                    fit: BoxFit.fill,
                    width: 100,
                    height: 100,
                  ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: () async {
                final img = await ImagePicker().pickImage(source: ImageSource.gallery);
                if (img != null) {
                  setState(() => _imageFile = File(img.path));
                  _checkIfChanged();
                }
              },
              child: CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColor().secondaryColor,
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 18,
                  )),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpdateActionButton() {
    return Obx(() => familyCon.familyMemberIsloading.value
        ? Container(margin: EdgeInsets.only(right: 20), width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
        : TextButton(
            onPressed: (isChanged && !familyCon.familyMemberIsloading.value) ? _handleUpdate : null,
            child: Text(
              'update'.tr,
              style: TextStyle(
                color: (isChanged && !familyCon.familyMemberIsloading.value) ? AppColor().lightCard : AppColor().lightCard.withOpacity(.6),
                fontFamily: AppFontStyle().fontMedium,
                fontSize: AppFontSize(context).normalTextSize + 1,
              ),
            ),
          ));
  }

  void _handleUpdate() {
    familyCon.updateProfileFamily(_imageFile ?? File(''), widget.familyMember.memberId!, widget.familyMember.memberType!, nameKhCon.text, nameEnCon.text, occupationCon.text, dobCon.text.isEmpty ? '2020-01-01' : dobCon.text, contactCon.text, emailCon.text, nationalIdCon.text, provinceCon.text, villageCon.text, communeCon.text, districtCon.text, context);
  }
}
