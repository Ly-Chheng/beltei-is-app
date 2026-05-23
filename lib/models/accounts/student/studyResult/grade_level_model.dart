class GradeLevelModel {
  int? code;
  String? description;
  List<GradeLevelData>? data;

  GradeLevelModel({this.code, this.description, this.data});

  GradeLevelModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    if (json['data'] != null) {
      data = <GradeLevelData>[];
      json['data'].forEach((v) {
        data!.add(GradeLevelData.fromJson(v));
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

class GradeLevelData {
  String? studentId;
  String? yearId;
  String? schoolLevelId;
  String? gradeLevelid;
  String? gradeLevel;
  String? classId;
  String? className;
  String? studentName;
  String? studentCode;
  String? studentImage;
  String? type;
  String? reportType;

  GradeLevelData({this.studentId, this.yearId, this.schoolLevelId, this.gradeLevelid, this.gradeLevel, this.classId, this.className, this.studentName, this.studentCode, this.studentImage, this.type, this.reportType});

  GradeLevelData.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    yearId = json['year_id'];
    schoolLevelId = json['school_level_id'];
    gradeLevelid = json['grade_levelid'];
    gradeLevel = json['grade_level'];
    classId = json['class_id'];
    className = json['class_name'];
    studentName = json['student_name'];
    studentCode = json['student_code'];
    studentImage = json['student_image'];
    type = json['type'];
    reportType = json['report_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['year_id'] = yearId;
    data['school_level_id'] = schoolLevelId;
    data['grade_levelid'] = gradeLevelid;
    data['grade_level'] = gradeLevel;
    data['class_id'] = classId;
    data['class_name'] = className;
    data['student_name'] = studentName;
    data['student_code'] = studentCode;
    data['student_image'] = studentImage;
    data['type'] = type;
    data['report_type'] = reportType;
    return data;
  }
}
