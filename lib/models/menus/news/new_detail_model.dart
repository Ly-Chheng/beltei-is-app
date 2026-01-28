class NewsDetailModel {
  int? code;
  String? message;
  List<Data>? data;

  NewsDetailModel({this.code, this.message, this.data});

  NewsDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? images;
  String? video;
  String? share;
  String? createdAt;
  String? createdDate;
  int? countImage;
  List<Albums>? albums;

  Data({this.id, this.title, this.description, this.images, this.video, this.share, this.createdAt, this.createdDate, this.countImage, this.albums});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    images = json['images'];
    video = json['video'];
    share = json['share'];
    createdAt = json['created_at'];
    createdDate = json['created_date'];
    countImage = json['count_image'];
    if (json['albums'] != null) {
      albums = <Albums>[];
      json['albums'].forEach((v) {
        albums!.add(Albums.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['images'] = images;
    data['video'] = video;
    data['share'] = share;
    data['created_at'] = createdAt;
    data['created_date'] = createdDate;
    data['count_image'] = countImage;
    if (albums != null) {
      data['albums'] = albums!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Albums {
  int? albumsId;
  String? name;
  String? url;
  int? primary;

  Albums({this.albumsId, this.name, this.url, this.primary});

  Albums.fromJson(Map<String, dynamic> json) {
    albumsId = json['albums_id'];
    name = json['name'];
    url = json['url'];
    primary = json['primary'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['albums_id'] = albumsId;
    data['name'] = name;
    data['url'] = url;
    data['primary'] = primary;
    return data;
  }
}
