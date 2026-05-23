class StudentExamScheduleModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentExamScheduleModel({this.code, this.description, this.data});

  StudentExamScheduleModel.fromJson(Map<String, dynamic> json) {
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
  String? date;
  String? examType;
  String? title;
  String? label;
  String? days;
  String? pdfFile;
  String? time;

  Data({this.date, this.examType, this.title, this.label, this.days, this.pdfFile, this.time});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    examType = json['exam_type'];
    title = json['title'];
    label = json['label'];
    days = json['days'];
    pdfFile = json['pdf_file'];
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['exam_type'] = examType;
    data['title'] = title;
    data['label'] = label;
    data['days'] = days;
    data['pdf_file'] = pdfFile;
    data['time'] = time;
    return data;
  }
}
