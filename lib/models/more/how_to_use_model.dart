class HowToUseModel {
  int? code;
  String? message;
  List<Data>? data;

  HowToUseModel({this.code, this.message, this.data});

  HowToUseModel.fromJson(Map<String, dynamic> json) {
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
  String? desc;
  String? thumbnail;
  String? video;
  int? orderby;
  int? status;
  List<Albums>? albums;

  Data({this.id, this.title, this.desc, this.thumbnail, this.video, this.orderby, this.status, this.albums});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    desc = json['desc'];
    thumbnail = json['thumbnail'];
    video = json['video'];
    orderby = json['orderby'];
    status = json['status'];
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
    data['desc'] = desc;
    data['thumbnail'] = thumbnail;
    data['video'] = video;
    data['orderby'] = orderby;
    data['status'] = status;
    if (albums != null) {
      data['albums'] = albums!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Albums {
  int? albumsId;
  String? name;

  Albums({this.albumsId, this.name});

  Albums.fromJson(Map<String, dynamic> json) {
    albumsId = json['albums_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['albums_id'] = albumsId;
    data['name'] = name;
    return data;
  }
}
