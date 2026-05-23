class StudentBookmarkModel {
  int? code;
  String? message;
  List<Data>? data;

  StudentBookmarkModel({this.code, this.message, this.data});

  StudentBookmarkModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add( Data.fromJson(v));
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
  String? courseTitle;
  bool? paid;
  List<Subjects>? subjects;

  Data({this.id, this.courseTitle, this.paid, this.subjects});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    courseTitle = json['course_title'];
    paid = json['paid'];
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add( Subjects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['course_title'] = courseTitle;
    data['paid'] = paid;
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  String? subjectId;
  String? title;
  String? images;

  Subjects({this.subjectId, this.title, this.images});

  Subjects.fromJson(Map<String, dynamic> json) {
    subjectId = json['subject_id'];
    title = json['title'];
    images = json['images'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subject_id'] = subjectId;
    data['title'] = title;
    data['images'] = images;
    return data;
  }
}
