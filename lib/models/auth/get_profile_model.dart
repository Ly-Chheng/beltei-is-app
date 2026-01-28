class GetProfileModel {
  int? code;
  String? status;
  String? message;
  Data? data;

  GetProfileModel({this.code, this.message, this.data});

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? studentCode;
  String? studentName;
  String? email;
  String? phoneNumber;
  String? dob;
  int? gender;
  String? profile;
  String? firstName;
  String? lastName;
  String? providerType;
  bool? isSurvey;

  Data({this.studentCode, this.studentName, this.email, this.phoneNumber, this.dob, this.gender, this.profile, this.firstName, this.lastName, this.providerType, this.isSurvey});

  Data.fromJson(Map<String, dynamic> json) {
    studentCode = json['student_code'];
    studentName = json['student_name'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    dob = json['dob'];
    gender = json['gender'];
    profile = json['profile'];
    firstName = json['firstname'];
    lastName = json['lastname'];
    providerType = json['provider'];
    isSurvey = json['survey'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_code'] = studentCode;
    data['student_name'] = studentName;
    data['email'] = email;
    data['phone_number'] = phoneNumber;
    data['dob'] = dob;
    data['gender'] = gender;
    data['profile'] = profile;
    data['firstname'] = firstName;
    data['lastname'] = lastName;
    data['provider'] = providerType;
    data['survey'] = isSurvey;
    return data;
  }
}
