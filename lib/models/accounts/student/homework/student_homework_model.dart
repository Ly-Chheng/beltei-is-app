class StudentHomeworkModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentHomeworkModel({this.code, this.description, this.data});

  StudentHomeworkModel.fromJson(Map<String, dynamic> json) {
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
  String? homeworkDate;
  String? homeworkDueDate;
  String? homeworkTitle;
  String? homeworkComment;
  String? homeworkId;
  String? homeworkFileType;
  String? homeworkFileUrl;
  String? posterName;
  String? studentName;
  String? studentImage;
  String? thumbnail;

  Data({
    this.homeworkDate,
    this.homeworkDueDate,
    this.homeworkTitle,
    this.homeworkComment,
    this.homeworkId,
    this.homeworkFileType,
    this.homeworkFileUrl,
    this.posterName,
    this.studentName,
    this.studentImage,
    this.thumbnail,
  });

  Data.fromJson(Map<String, dynamic> json) {
    homeworkDate = json['homework_date'];
    homeworkDueDate = json['homework_due_date'];
    homeworkTitle = json['homework_title'];
    homeworkComment = json['homework_comment'];
    homeworkId = json['homework_id'];
    homeworkFileType = json['homework_file_type'];
    homeworkFileUrl = json['homework_file_url'];
    posterName = json['poster_name'];
    studentName = json['student_name'];
    studentImage = json['student_image'];
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['homework_date'] = homeworkDate;
    data['homework_due_date'] = homeworkDueDate;
    data['homework_title'] = homeworkTitle;
    data['homework_comment'] = homeworkComment;
    data['homework_id'] = homeworkId;
    data['homework_file_type'] = homeworkFileType;
    data['homework_file_url'] = homeworkFileUrl;
    data['poster_name'] = posterName;
    data['student_name'] = studentName;
    data['student_image'] = studentImage;
    data['thumbnail'] = thumbnail;
    return data;
  }
}
