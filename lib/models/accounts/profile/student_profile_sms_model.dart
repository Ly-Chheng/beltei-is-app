class StudentProfileSMSModel {
  int? code;
  String? description;
  StudentData? data;

  StudentProfileSMSModel({this.code, this.description, this.data});

  StudentProfileSMSModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    data = json['data'] != null ? StudentData.fromJson(json['data']) : null;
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

class StudentData {
  String? familyid;
  String? familyCode;
  String? schoolid;
  String? fatherName;
  String? motherName;
  String? walletPin;
  String? gender;
  String? studentId;
  String? studentCode;
  String? studentNum;
  String? studentName;
  String? studentNameKh;
  String? accountType;
  String? dateOfBirth;
  String? gradeLevel;
  String? yearid;
  String? phone;
  String? className;
  String? schoolName;
  String? occupation;
  String? fatherImage;
  String? motherImage;
  String? image;
  String? familyQrCode;
  String? familyName;

  StudentData(
      {this.familyid,
      this.familyCode,
      this.schoolid,
      this.fatherName,
      this.motherName,
      this.walletPin,
      this.gender,
      this.studentId,
      this.studentCode,
      this.studentNum,
      this.studentName,
      this.studentNameKh,
      this.accountType,
      this.dateOfBirth,
      this.gradeLevel,
      this.yearid,
      this.phone,
      this.className,
      this.schoolName,
      this.occupation,
      this.fatherImage,
      this.motherImage,
      this.image,
      this.familyQrCode,
      this.familyName});

  StudentData.fromJson(Map<String, dynamic> json) {
    familyid = json['familyid'];
    familyCode = json['family_code'];
    schoolid = json['schoolid'];
    fatherName = json['father_name'];
    motherName = json['mother_name'];
    walletPin = json['wallet_pin'];
    gender = json['gender'];
    studentId = json['student_id'];
    studentCode = json['student_code'];
    studentNum = json['student_num'];
    studentName = json['student_name'];
    studentNameKh = json['student_name_kh'];
    accountType = json['account_type'];
    dateOfBirth = json['date_of_birth'];
    gradeLevel = json['grade_level'];
    yearid = json['yearid'];
    phone = json['phone'];
    className = json['class_name'];
    schoolName = json['school_name'];
    occupation = json['occupation'];
    fatherImage = json['father_image'];
    motherImage = json['mother_image'];
    image = json['image'];
    familyQrCode = json['family_qr_code'];
    familyName = json['family_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['familyid'] = familyid;
    data['family_code'] = familyCode;
    data['schoolid'] = schoolid;
    data['father_name'] = fatherName;
    data['mother_name'] = motherName;
    data['wallet_pin'] = walletPin;
    data['gender'] = gender;
    data['student_id'] = studentId;
    data['student_code'] = studentCode;
    data['student_num'] = studentNum;
    data['student_name'] = studentName;
    data['student_name_kh'] = studentNameKh;
    data['account_type'] = accountType;
    data['date_of_birth'] = dateOfBirth;
    data['grade_level'] = gradeLevel;
    data['yearid'] = yearid;
    data['phone'] = phone;
    data['class_name'] = className;
    data['school_name'] = schoolName;
    data['occupation'] = occupation;
    data['father_image'] = fatherImage;
    data['mother_image'] = motherImage;
    data['image'] = image;
    data['family_qr_code'] = familyQrCode;
    data['family_name'] = familyName;
    return data;
  }
}
