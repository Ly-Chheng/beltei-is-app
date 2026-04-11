class ParentProfileModel {
  int? code;
  String? description;
  Data? data;

  ParentProfileModel({this.code, this.description, this.data});

  ParentProfileModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['description'] = description;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? familyid;
  String? familyCode;
  String? schoolid;
  String? fatherName;
  String? motherName;
  String? pinId;
  String? walletPin;
  String? phone;
  String? accountType;
  String? isChanged;
  String? fatherImage;
  String? motherImage;
  String? familyQrCode;
  String? familyName;
  String? image;
  String? token;

  Data({
    this.familyid,
    this.familyCode,
    this.schoolid,
    this.fatherName,
    this.motherName,
    this.pinId,
    this.walletPin,
    this.phone,
    this.accountType,
    this.isChanged,
    this.fatherImage,
    this.motherImage,
    this.familyQrCode,
    this.familyName,
    this.image,
    this.token,
  });

  Data.fromJson(Map<String, dynamic> json) {
    familyid = json['familyid'];
    familyCode = json['family_code'];
    schoolid = json['schoolid'];
    fatherName = json['father_name'];
    motherName = json['mother_name'];
    pinId = json['pin_id'];
    walletPin = json['wallet_pin'];
    phone = json['phone'];
    accountType = json['account_type'];
    isChanged = json['is_changed'];
    fatherImage = json['father_image'];
    motherImage = json['mother_image'];
    familyQrCode = json['family_qr_code'];
    familyName = json['family_name'];
    image = json['image'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['familyid'] = familyid;
    data['family_code'] = familyCode;
    data['schoolid'] = schoolid;
    data['father_name'] = fatherName;
    data['mother_name'] = motherName;
    data['pin_id'] = pinId;
    data['wallet_pin'] = walletPin;
    data['phone'] = phone;
    data['account_type'] = accountType;
    data['is_changed'] = isChanged;
    data['father_image'] = fatherImage;
    data['mother_image'] = motherImage;
    data['family_qr_code'] = familyQrCode;
    data['family_name'] = familyName;
    data['image'] = image;
    data['token'] = token;
    return data;
  }
}
