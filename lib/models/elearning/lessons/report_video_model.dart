class ReportVideoModel {
  int? code;
  String? message;
  List<Data>? data;

  ReportVideoModel({this.code, this.message, this.data});

  ReportVideoModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? complaintText;
  String? filePath;
  String? submittedDate;

  Data({this.id, this.complaintText, this.filePath, this.submittedDate});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    complaintText = json['complaint_text'];
    filePath = json['file_path'];
    submittedDate = json['submitted_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['complaint_text'] = complaintText;
    data['file_path'] = filePath;
    data['submitted_date'] = submittedDate;
    return data;
  }
}
