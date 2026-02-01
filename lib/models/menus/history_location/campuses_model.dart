class CampuseseModel {
  int? code;
  String? message;
  List<Data>? data;
  int? total;

  CampuseseModel({this.code, this.message, this.data, this.total});

  CampuseseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? images;
  int? orderby;
  int? status;
  int? category;
  String? videoUrl;

  Data({this.id, this.title, this.images, this.orderby, this.status, this.category, this.videoUrl});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    images = json['images'];
    orderby = json['orderby'];
    status = json['status'];
    category = json['category'];
    videoUrl = json['video_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['images'] = images;
    data['orderby'] = orderby;
    data['status'] = status;
    data['category'] = category;
    data['video_url'] = videoUrl;
    return data;
  }
}
