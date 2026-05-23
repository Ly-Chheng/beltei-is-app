class StudentCourseModel {
  int? code;
  String? message;
  List<Data>? data;

  StudentCourseModel({this.code, this.message, this.data});

  StudentCourseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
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
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? studentId;
  String? courseId;
  String? title;
  String? images;
  String? duration;
  String? subscribed;
  String? expired;
  String? status;
  String? paid;

  Data({this.id, this.studentId, this.courseId, this.title, this.images, this.duration, this.subscribed, this.expired, this.status, this.paid});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    studentId = json['student_id'];
    courseId = json['course_id'];
    title = json['title'];
    images = json['images'];
    duration = json['duration'];
    subscribed = json['subscribed'];
    expired = json['expired'];
    status = json['status'];
    paid = json['paid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['student_id'] = studentId;
    data['course_id'] = courseId;
    data['title'] = title;
    data['images'] = images;
    data['duration'] = duration;
    data['subscribed'] = subscribed;
    data['expired'] = expired;
    data['status'] = status;
    data['paid'] = paid;
    return data;
  }
}
