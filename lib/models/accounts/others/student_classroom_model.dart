class StudentClassroomModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentClassroomModel({this.code, this.description, this.data});

  StudentClassroomModel.fromJson(Map<String, dynamic> json) {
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
  String? studentId;
  String? studentNumber;
  String? studentName;
  String? studentImage;
  String? gradeLevelId;
  String? schoolLevelId;
  String? schoolId;
  String? classId;
  String? className;
  String? mainProgram;
  String? studentEnrollDate;

  Data({this.studentId, this.studentNumber, this.studentName, this.studentImage, this.gradeLevelId, this.schoolLevelId, this.schoolId, this.classId, this.className, this.mainProgram, this.studentEnrollDate});

  Data.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    studentNumber = json['student_number'];
    studentName = json['student_name'];
    studentImage = json['student_image'];
    gradeLevelId = json['grade_level_id'];
    schoolLevelId = json['school_level_id'];
    schoolId = json['school_id'];
    classId = json['class_id'];
    className = json['class_name'];
    mainProgram = json['main_program'];
    studentEnrollDate = json['student_enroll_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['student_number'] = studentNumber;
    data['student_name'] = studentName;
    data['student_image'] = studentImage;
    data['grade_level_id'] = gradeLevelId;
    data['school_level_id'] = schoolLevelId;
    data['school_id'] = schoolId;
    data['class_id'] = classId;
    data['class_name'] = className;
    data['main_program'] = mainProgram;
    data['student_enroll_date'] = studentEnrollDate;
    return data;
  }
}
