class ProfileProgressModel {
  int? code;
  String? description;
  Data? data;

  ProfileProgressModel({this.code, this.description, this.data});

  ProfileProgressModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['description'] = description;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? title;
  double? progress;
  bool? document;
  bool? personalInfo;
  bool? pickup;

  Data({this.title, this.progress, this.document, this.personalInfo, this.pickup});

  Data.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    progress = json['progress'];
    document = json['document'];
    personalInfo = json['personal_info'];
    pickup = json['pickup'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['progress'] = progress;
    data['document'] = document;
    data['personal_info'] = personalInfo;
    data['pickup'] = pickup;
    return data;
  }
}
