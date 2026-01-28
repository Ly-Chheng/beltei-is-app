class JobOpportunityModel {
  int? code;
  String? message;
  List<Data>? data;

  JobOpportunityModel({this.code, this.message, this.data});

  JobOpportunityModel.fromJson(Map<String, dynamic> json) {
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
  String? images;
  String? createdAt;
  int? views;

  Data({this.id, this.title, this.images, this.createdAt, this.views});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    images = json['images'];
    createdAt = json['created_at'];
    views = json['views'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['images'] = images;
    data['created_at'] = createdAt;
    data['views'] = views;
    return data;
  }
}
