class CampusesDetailModel {
  int? code;
  String? message;
  List<Data>? data; // Changed from Data? to List<Data>?

  CampusesDetailModel({this.code, this.message, this.data});

  CampusesDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? title;
  String? description;
  String? directions; // Updated to match JSON "directions"
  double? latitude;
  double? longitude;
  String? primaryVideo;
  String? subVideo;
  String? images; // Updated to match JSON "images"
  String? cover;
  int? orderby;
  int? status;

  Data({this.id, this.title, this.description, this.directions, this.latitude, this.longitude, this.primaryVideo, this.subVideo, this.images, this.cover, this.orderby, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    directions = json['directions']; // Fixed name
    latitude = (json['latitude'] as num?)?.toDouble();
    longitude = (json['longitude'] as num?)?.toDouble();
    primaryVideo = json['primary_video'];
    subVideo = json['sub_video'];
    images = json['images']; // Fixed name
    cover = json['cover'];
    orderby = json['orderby'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['directions'] = directions;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['primary_video'] = primaryVideo;
    data['sub_video'] = subVideo;
    data['images'] = images;
    data['cover'] = cover;
    data['orderby'] = orderby;
    data['status'] = status;
    return data;
  }
}
