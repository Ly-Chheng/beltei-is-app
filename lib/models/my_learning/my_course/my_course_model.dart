class MyCourseModel {
  int? code;
  String? message;
  List<MyCourseData>? data;

  MyCourseModel({this.code, this.message, this.data});

  MyCourseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <MyCourseData>[];
      json['data'].forEach((v) {
        data!.add(MyCourseData.fromJson(v));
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

class MyCourseData {
  int? id;
  String? title;
  String? startDate;
  String? expiresAt;
  String? progress;
  String? image;

  MyCourseData({this.id, this.title, this.startDate, this.expiresAt, this.progress, this.image});

  MyCourseData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    startDate = json['start_date'];
    expiresAt = json['expires_at'];
    progress = json['progress'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type_id'] = id;
    data['title'] = title;
    data['start_date'] = startDate;
    data['expires_at'] = expiresAt;
    data['progress'] = progress;
    data['image'] = image;
    return data;
  }
}
