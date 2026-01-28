class VerifyOTPModel {
  int? code;
  String? message;
  Data? data;

  VerifyOTPModel({this.code, this.message, this.data});

  VerifyOTPModel.fromJson(Map<String, dynamic> json) {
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
  String? email;
  String? phoneNumber;
  String? resetToken;

  Data({this.email, this.phoneNumber, this.resetToken});

  Data.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    phoneNumber = json['phone_number'];
    resetToken = json['reset_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (email != null) {
      data['email'] = email;
    }
    if (phoneNumber != null) {
      data['phone_number'] = phoneNumber;
    }
    if (resetToken != null) {
      data['reset_token'] = resetToken;
    }
    return data;
  }
}
