class BannerModel {
  int? code;
  String? message;
  List<Data>? data;

  BannerModel({this.code, this.message, this.data});

  BannerModel.fromJson(Map<String, dynamic> json) {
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
  String? orderby;
  String? images;

  Data({this.id, this.orderby, this.images});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderby = json['orderby'];
    images = json['images'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['orderby'] = orderby;
    data['images'] = images;
    return data;
  }
}
