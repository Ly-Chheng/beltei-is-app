class LoginModel {
  int? code;
  String? message;
  Data? data;

  LoginModel({this.code, this.message, this.data});

  LoginModel.fromJson(Map<String, dynamic> json) {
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
  String? idCard;
  String? fullname;
  String? accessToken;
  String? refreshToken;
  String? deviceId;
  bool? isPasswordChanged;

  Data({this.idCard, this.fullname, this.accessToken, this.refreshToken, this.deviceId, this.isPasswordChanged});

  Data.fromJson(Map<String, dynamic> json) {
    idCard = json['id_card'];
    fullname = json['fullname'];
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    deviceId = json['device_id'];
    isPasswordChanged = json['is_password_changed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_card'] = idCard;
    data['fullname'] = fullname;
    data['access_token'] = accessToken;
    data['refresh_token'] = refreshToken;
    data['device_id'] = deviceId;
    data['is_password_changed'] = isPasswordChanged;
    return data;
  }
}
