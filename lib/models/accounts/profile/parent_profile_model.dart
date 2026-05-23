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
  String? walletPin;
  String? fatherName;
  String? motherName;
  String? fatherImage;
  String? motherImage;
  String? image;
  String? accountType;
  String? familyQrCode;
  String? familyName;

  Data({
    this.familyid,
    this.familyCode,
    this.schoolid,
    this.walletPin,
    this.fatherName,
    this.motherName,
    this.fatherImage,
    this.motherImage,
    this.image,
    this.accountType,
    this.familyQrCode,
    this.familyName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    familyid = json['familyid'];
    familyCode = json['family_code'];
    schoolid = json['schoolid'];
    walletPin = json['wallet_pin'];
    fatherName = json['father_name'];
    motherName = json['mother_name'];
    fatherImage = json['father_image'];
    motherImage = json['mother_image'];
    image = json['image'];
    accountType = json['account_type'];
    familyQrCode = json['family_qr_code'];
    familyName = json['family_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['familyid'] = familyid;
    data['family_code'] = familyCode;
    data['schoolid'] = schoolid;
    data['wallet_pin'] = walletPin;
    data['father_name'] = fatherName;
    data['mother_name'] = motherName;
    data['father_image'] = fatherImage;
    data['mother_image'] = motherImage;
    data['image'] = image;
    data['account_type'] = accountType;
    data['family_qr_code'] = familyQrCode;
    data['family_name'] = familyName;
    return data;
  }
}
