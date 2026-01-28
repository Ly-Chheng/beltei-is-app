class NewsModel {
  int? code;
  String? message;
  List<Data>? data;
  int? total;

  NewsModel({this.code, this.message, this.data, this.total});

  NewsModel.fromJson(Map<String, dynamic> json) {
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
  int? categoriesId;
  String? categoriesName;
  int? newsId;
  int? isVideo;
  int? isPin;
  String? title;
  String? images;
  String? pdf;
  String? createdAt;
  String? views;
  int? status;

  Data({this.categoriesId, this.categoriesName, this.newsId, this.isVideo, this.isPin, this.title, this.images, this.pdf, this.createdAt, this.views, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    categoriesId = json['categories_id'];
    categoriesName = json['categories_title'];
    newsId = json['news_id'];
    isVideo = json['is_video'];
    isPin = json['is_pin'];
    title = json['title'];
    images = json['images'];
    pdf = json['pdf'];
    createdAt = json['created_at'];
    views = json['views'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['categories_id'] = categoriesId;
    data['categories_title'] = categoriesName;
    data['news_id'] = newsId;
    data['is_video'] = isVideo;
    data['is_pin'] = isPin;
    data['title'] = title;
    data['images'] = images;
    data['pdf'] = pdf;
    data['created_at'] = createdAt;
    data['views'] = views;
    data['status'] = status;
    return data;
  }
}
