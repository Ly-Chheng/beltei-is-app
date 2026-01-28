class CampusesDetailModel {
  int? code;
  String? message;
  Data? data;

  CampusesDetailModel({this.code, this.message, this.data});

  CampusesDetailModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? description;
  String? direction;
  double? latitude;
  double? longitude;
  String? primaryVideo;
  String? subVideo;
  String? image;
  String? cover;
  int? orderby;
  int? status;

  Data({this.id, this.title, this.description, this.direction, this.latitude, this.longitude, this.primaryVideo, this.subVideo, this.image, this.cover, this.orderby, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    direction = json['direction'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    primaryVideo = json['primary_video'];
    subVideo = json['sub_video'];
    image = json['image'];
    cover = json['cover'];
    orderby = json['orderby'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['direction'] = direction;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['primary_video'] = primaryVideo;
    data['sub_video'] = subVideo;
    data['image'] = image;
    data['cover'] = cover;
    data['orderby'] = orderby;
    data['status'] = status;
    return data;
  }
}
