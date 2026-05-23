class ChildrenModel {
  int? code;
  String? description;
  List<ChildrenData>? data;

  ChildrenModel({this.code, this.description, this.data});

  ChildrenModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    if (json['data'] != null) {
      data = <ChildrenData>[];
      json['data'].forEach((v) {
        data!.add(ChildrenData.fromJson(v));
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

class ChildrenData {
  String? studentId;
  String? studentNumber;
  String? studentName;
  String? studentImage;
  String? className;
  String? mainProgram;
  String? classId;
  String? studentEnrollDate;

  ChildrenData({
    this.studentId,
    this.studentNumber,
    this.studentName,
    this.studentImage,
    this.className,
    this.mainProgram,
    this.classId,
    this.studentEnrollDate,
  });

  ChildrenData.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    studentNumber = json['student_number'];
    studentName = json['student_name'];
    studentImage = json['student_image'];
    className = json['class_name'];
    mainProgram = json['main_program'];
    classId = json['class_id'];
    studentEnrollDate = json['student_enroll_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['student_number'] = studentNumber;
    data['student_name'] = studentName;
    data['student_image'] = studentImage;
    data['class_name'] = className;
    data['main_program'] = mainProgram;
    data['class_id'] = classId;
    data['student_enroll_date'] = studentEnrollDate;
    return data;
  }
}
