import 'dart:io';

import 'package:beltei_is_app/models/accounts/parent/profile/children_model.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/family_member_model.dart';
import 'package:beltei_is_app/models/accounts/parent/profile/profile_progress_model.dart';
import 'package:beltei_is_app/models/accounts/profile/parent_profile_model.dart';
import 'package:beltei_is_app/models/accounts/profile/student_profile_model.dart';
import 'package:beltei_is_app/models/accounts/profile/student_profile_sms_model.dart';
import 'package:beltei_is_app/models/message_response_model.dart';
import 'package:beltei_is_app/services/base_api_service.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/widgets/custom_alert_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  Rx<StudentProfileModel> studentProfile = StudentProfileModel().obs;
  Rx<StudentProfileSMSModel> studentProfileSMS = StudentProfileSMSModel().obs;
  Rx<ParentProfileModel> parentProfileSMS = ParentProfileModel().obs;
  Rx<ProfileProgressModel> profileProgress = ProfileProgressModel().obs;
  Rx<ChildrenModel> children = ChildrenModel().obs;
  Rx<FamilyMemberModel> familyMember = FamilyMemberModel().obs;
  Rx<MessageResponseModel> familyMemberUpdate = MessageResponseModel().obs;

  final String deviceId = GetStorage().read('deviceId') ?? '';
  final int accountId = int.parse(GetStorage().read('accountId') ?? '0');

  var stuIsLoading = false.obs;
  var stuErrorMessage = ''.obs;

  var stuSMSIsLoading = false.obs;
  var stuSMSErrorMessage = ''.obs;

  var parIsLoading = false.obs;
  var parErrorMessage = ''.obs;

  var isLoading = false.obs;
  var message = ''.obs;

  var childIsloading = false.obs;
  var childErrorMessage = ''.obs;

  var familyMemberIsloading = false.obs;
  var familyMemberErrorMessage = ''.obs;

  // ===============================
  // GET STUDENT PROFILE
  // ===============================
  Future<void> fetchStudentProfile() async {
    stuIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'auth/get-student',
        method: Method.get,
        query: {
          'device_id': deviceId.toString(),
          'account': accountId.toString(),
        },
      );
      studentProfile.value = StudentProfileModel.fromJson(response);
    } catch (e) {
      stuErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      stuIsLoading(false);
    }
  }

  // ===============================
  // GET STUDENT PROFILE (SMS)
  // ===============================
  Future<void> fetchStudentProfileSMS() async {
    stuSMSIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-profile',
        baseUrl: BaseUrl.student,
        method: Method.get,
      );
      studentProfileSMS.value = StudentProfileSMSModel.fromJson(response);
      if (studentProfileSMS.value.code == 200) {
        final studentId = studentProfileSMS.value.data?.studentId;
        GetStorage().write('studentId', studentId);
      }
    } catch (e) {
      stuSMSErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      stuSMSIsLoading(false);
    }
  }

  // ===============================
  // GET PARENT PROFILE (SMS)
  // ===============================
  Future<void> fetchParentProfileSMS() async {
    parIsLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-profile',
        baseUrl: BaseUrl.parent,
        method: Method.get,
      );
      parentProfileSMS.value = ParentProfileModel.fromJson(response);

      if (parentProfileSMS.value.code == 200) {
        final walletPin = parentProfileSMS.value.data?.walletPin;
        GetStorage().write('wallet_pin', walletPin);
      }
    } catch (e) {
      parErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      parIsLoading(false);
    }
  }

  // ===============================
  // GET PARENT PROFILE PROGRESS (SMS)
  // ===============================
  Future<void> fetchProfileProgress() async {
    isLoading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/progress-bar',
        method: Method.get,
        baseUrl: BaseUrl.parent,
      );
      profileProgress.value = ProfileProgressModel.fromJson(response);
    } catch (e) {
      message.value = 'somethingWrong'.tr;
    } finally {
      isLoading(false);
    }
  }

  // ===============================
  // GET PARENT PROFILE PROGRESS (SMS)
  // ===============================
  Future<void> fetchChildren() async {
    childIsloading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-children',
        method: Method.get,
        baseUrl: BaseUrl.parent,
      );
      children.value = ChildrenModel.fromJson(response);
    } catch (e) {
      childErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      childIsloading(false);
    }
  }

  // ===============================
  // GET FAMILY MEMBER
  // ===============================
  Future<void> fetchFamilyMember() async {
    familyMemberIsloading(true);
    try {
      final response = await BaseApiService().requests(
        endpoint: 'accounts/get-family-gallery',
        method: Method.get,
        baseUrl: BaseUrl.parent,
      );
      familyMember.value = FamilyMemberModel.fromJson(response);
    } catch (e) {
      familyMemberErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      familyMemberIsloading(false);
    }
  }

  // ===============================
  // UPDATE FAMILY MEMBER
  // ===============================
  Future<void> updateProfileFamily(
    File? image,
    String memberId,
    String memberType,
    String memberNameKh,
    String memberNameEn,
    String memberOccupation,
    String memberDob,
    String memberContact,
    String memberEmail,
    String memberNationalId,
    String memberProvince,
    String memberVillage,
    String memberCommune,
    String memberDistrict,
    BuildContext context,
  ) async {
    familyMemberIsloading(true);
    bool hasImage = image != null && image.path.isNotEmpty;
    try {
      final response = await BaseApiService().uploadMultipart(
        endpoint: 'accounts/edit-relative',
        baseUrl: BaseUrl.parent,
        fields: {
          "member_id": memberId,
          "member_type": memberType,
          "member_name_kh": memberNameKh,
          "member_name_en": memberNameEn,
          "member_occupation": memberOccupation,
          "member_dob": memberDob,
          "member_contact": memberContact,
          "member_email": memberEmail,
          "member_national_id": memberNationalId,
          "member_province": memberProvince,
          "member_village": memberVillage,
          "member_commune": memberCommune,
          "member_district": memberDistrict,
        },
        file: hasImage ? image : null,
        fileFieldName: 'member_image',
      );

      familyMemberUpdate.value = MessageResponseModel.fromJson(response);
      if (response['code'] == 200) {
        if (Get.context!.mounted) {
          customAlert(
            context: Get.context!,
            desc: "update_success_msg".tr,
            onPressed: () => Get.back(),
            color: AppColor().successColor,
            icon: Icons.check_circle_rounded,
          );
        } else {
          customAlert(
            context: Get.context!,
            desc: response['description'] ?? 'somethingWrong'.tr,
            onPressed: () => Get.back(),
            color: AppColor().dangerColor,
          );
        }
      }
    } catch (e) {
      familyMemberErrorMessage.value = 'somethingWrong'.tr;
    } finally {
      familyMemberIsloading(false);
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchChildren();
  }
}
