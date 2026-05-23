class FamilyMemberModel {
  int? code;
  String? description;
  List<Data>? data;

  FamilyMemberModel({this.code, this.description, this.data});

  FamilyMemberModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['description'] = description;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? memberId;
  String? memberRelationship;
  String? memberCode;
  String? memberType;
  String? memberNameEn;
  String? memberNameKh;
  String? memberFirstNameEn;
  String? memberFirstNameKh;
  String? memberLastNameEn;
  String? memberLastNameKh;
  String? memberNickname;
  String? memberGender;
  String? memberNote;
  String? memberChildNumber;
  String? memberOccupation;
  String? memberContact;
  String? memberContact2;
  String? memberDob;
  String? memberReligion;
  String? memberNationality;
  String? memberNationalId;
  String? memberProgram;
  String? memberImage;
  String? memberEmail;
  String? memberAddress;
  String? memberVillage;
  String? memberCommune;
  String? memberDistrict;
  String? memberProvince;
  String? memberVillageId;
  String? memberCommuneId;
  String? memberDistrictId;
  String? memberProvinceId;
  String? memberAddressDetail;
  String? campusName;

  Data(
      {this.memberId,
      this.memberRelationship,
      this.memberCode,
      this.memberType,
      this.memberNameEn,
      this.memberNameKh,
      this.memberFirstNameEn,
      this.memberFirstNameKh,
      this.memberLastNameEn,
      this.memberLastNameKh,
      this.memberNickname,
      this.memberGender,
      this.memberNote,
      this.memberChildNumber,
      this.memberOccupation,
      this.memberContact,
      this.memberContact2,
      this.memberDob,
      this.memberReligion,
      this.memberNationality,
      this.memberNationalId,
      this.memberProgram,
      this.memberImage,
      this.memberEmail,
      this.memberAddress,
      this.memberVillage,
      this.memberCommune,
      this.memberDistrict,
      this.memberProvince,
      this.memberVillageId,
      this.memberCommuneId,
      this.memberDistrictId,
      this.memberProvinceId,
      this.memberAddressDetail,
      this.campusName});

  Data.fromJson(Map<String, dynamic> json) {
    memberId = json['member_id'];
    memberRelationship = json['member_relationship'];
    memberCode = json['member_code'];
    memberType = json['member_type'];
    memberNameEn = json['member_name_en'];
    memberNameKh = json['member_name_kh'];
    memberFirstNameEn = json['member_first_name_en'];
    memberFirstNameKh = json['member_first_name_kh'];
    memberLastNameEn = json['member_last_name_en'];
    memberLastNameKh = json['member_last_name_kh'];
    memberNickname = json['member_nickname'];
    memberGender = json['member_gender'];
    memberNote = json['member_note'];
    memberChildNumber = json['member_child_number'];
    memberOccupation = json['member_occupation'];
    memberContact = json['member_contact'];
    memberContact2 = json['member_contact2'];
    memberDob = json['member_dob'];
    memberReligion = json['member_religion'];
    memberNationality = json['member_nationality'];
    memberNationalId = json['member_national_id'];
    memberProgram = json['member_program'];
    memberImage = json['member_image'];
    memberEmail = json['member_email'];
    memberAddress = json['member_address'];
    memberVillage = json['member_village'];
    memberCommune = json['member_commune'];
    memberDistrict = json['member_district'];
    memberProvince = json['member_province'];
    memberVillageId = json['member_village_id'];
    memberCommuneId = json['member_commune_id'];
    memberDistrictId = json['member_district_id'];
    memberProvinceId = json['member_province_id'];
    memberAddressDetail = json['member_address_detail'];
    campusName = json['campus_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['member_id'] = memberId;
    data['member_relationship'] = memberRelationship;
    data['member_code'] = memberCode;
    data['member_type'] = memberType;
    data['member_name_en'] = memberNameEn;
    data['member_name_kh'] = memberNameKh;
    data['member_first_name_en'] = memberFirstNameEn;
    data['member_first_name_kh'] = memberFirstNameKh;
    data['member_last_name_en'] = memberLastNameEn;
    data['member_last_name_kh'] = memberLastNameKh;
    data['member_nickname'] = memberNickname;
    data['member_gender'] = memberGender;
    data['member_note'] = memberNote;
    data['member_child_number'] = memberChildNumber;
    data['member_occupation'] = memberOccupation;
    data['member_contact'] = memberContact;
    data['member_contact2'] = memberContact2;
    data['member_dob'] = memberDob;
    data['member_religion'] = memberReligion;
    data['member_nationality'] = memberNationality;
    data['member_national_id'] = memberNationalId;
    data['member_program'] = memberProgram;
    data['member_image'] = memberImage;
    data['member_email'] = memberEmail;
    data['member_address'] = memberAddress;
    data['member_village'] = memberVillage;
    data['member_commune'] = memberCommune;
    data['member_district'] = memberDistrict;
    data['member_province'] = memberProvince;
    data['member_village_id'] = memberVillageId;
    data['member_commune_id'] = memberCommuneId;
    data['member_district_id'] = memberDistrictId;
    data['member_province_id'] = memberProvinceId;
    data['member_address_detail'] = memberAddressDetail;
    data['campus_name'] = campusName;
    return data;
  }
}
