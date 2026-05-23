class StudentClassScheduleModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentClassScheduleModel({this.code, this.description, this.data});

  StudentClassScheduleModel.fromJson(Map<String, dynamic> json) {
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
  String? subjectName;
  String? from;
  String? to;
  String? duration;
  String? teacherName;
  String? date;

  Data({this.subjectName, this.from, this.to, this.duration, this.teacherName, this.date});

  Data.fromJson(Map<String, dynamic> json) {
    subjectName = json['subject_name'];
    from = json['from'];
    to = json['to'];
    duration = json['duration'];
    teacherName = json['teacher_name'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subject_name'] = subjectName;
    data['from'] = from;
    data['to'] = to;
    data['duration'] = duration;
    data['teacher_name'] = teacherName;
    data['date'] = date;
    return data;
  }
}
