class StudentProfileModel {
  int? code;
  String? message;
  Data? data;

  StudentProfileModel({this.code, this.message, this.data});

  StudentProfileModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  int? branchId;
  String? idCard;
  String? fullName;
  int? gender;
  String? dob;
  dynamic photo;
  String? parentPhone;
  String? password;
  String? uniqueId;
  String? qrcode;
  int? status;
  int? type;
  String? rememberToken;
  String? createdAt;
  String? updatedAt;
  int? isPasswordChanged;

  Data({this.id, this.userId, this.branchId, this.idCard, this.fullName, this.gender, this.dob, this.photo, this.parentPhone, this.password, this.uniqueId, this.qrcode, this.status, this.type, this.rememberToken, this.createdAt, this.updatedAt, this.isPasswordChanged});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    branchId = json['branch_id'];
    idCard = json['id_card'];
    fullName = json['full_name'];
    gender = json['gender'];
    dob = json['dob'];
    photo = json['photo'];
    parentPhone = json['parent_phone'];
    password = json['password'];
    uniqueId = json['uniqueId'];
    qrcode = json['qrcode'];
    status = json['status'];
    type = json['type'];
    rememberToken = json['remember_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isPasswordChanged = json['is_password_changed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['branch_id'] = branchId;
    data['id_card'] = idCard;
    data['full_name'] = fullName;
    data['gender'] = gender;
    data['dob'] = dob;
    data['photo'] = photo;
    data['parent_phone'] = parentPhone;
    data['password'] = password;
    data['uniqueId'] = uniqueId;
    data['qrcode'] = qrcode;
    data['status'] = status;
    data['type'] = type;
    data['remember_token'] = rememberToken;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['is_password_changed'] = isPasswordChanged;
    return data;
  }
}
