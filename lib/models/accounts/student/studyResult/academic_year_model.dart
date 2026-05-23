class AcademicYearModel {
  int? code;
  String? description;
  List<Data>? data;

  AcademicYearModel({this.code, this.description, this.data});

  AcademicYearModel.fromJson(Map<String, dynamic> json) {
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
  String? yearId;
  String? yearLabel;

  Data({this.yearId, this.yearLabel});

  Data.fromJson(Map<String, dynamic> json) {
    yearId = json['year_id'];
    yearLabel = json['year_label'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['year_id'] = yearId;
    data['year_label'] = yearLabel;
    return data;
  }
}
