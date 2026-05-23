class FeedbackProgramModel {
  int? code;
  String? description;
  List<Data>? data;

  FeedbackProgramModel({this.code, this.description, this.data});

  FeedbackProgramModel.fromJson(Map<String, dynamic> json) {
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
  String? programId;
  String? programName;

  Data({this.programId, this.programName});

  Data.fromJson(Map<String, dynamic> json) {
    programId = json['program_id'];
    programName = json['program_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['program_id'] = programId;
    data['program_name'] = programName;
    return data;
  }
}
