class FacebookPageModel {
  int? code;
  String? message;
  List<Data>? data;
  int? total;

  FacebookPageModel({this.code, this.message, this.data, this.total});

  FacebookPageModel.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  String? title;
  String? nickname;
  int? faceId;
  String? url;
  String? images;
  int? orderby;
  int? status;

  Data({this.id, this.userId, this.title, this.nickname, this.faceId, this.url, this.images, this.orderby, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    title = json['title'];
    nickname = json['nickname'];
    faceId = json['face_id'];
    url = json['url'];
    images = json['images'];
    orderby = json['orderby'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['title'] = title;
    data['nickname'] = nickname;
    data['face_id'] = faceId;
    data['url'] = url;
    data['images'] = images;
    data['orderby'] = orderby;
    data['status'] = status;
    return data;
  }
}
