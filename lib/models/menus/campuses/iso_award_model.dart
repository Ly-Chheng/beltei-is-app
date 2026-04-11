class ISOAwardModel {
  int? code;
  String? message;
  List<DataIsoAward>? data;

  ISOAwardModel({this.code, this.message, this.data});

  ISOAwardModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DataIsoAward>[];
      json['data'].forEach((v) {
        data!.add(DataIsoAward.fromJson(v));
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

class DataIsoAward {
  int? id;
  String? primaryVideo;
  String? subVideo;
  String? title;
  String? desc;
  String? image;
  List<Albums>? albums;

  DataIsoAward({this.id, this.primaryVideo, this.subVideo, this.title, this.desc, this.image, this.albums});

  DataIsoAward.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    primaryVideo = json['primary_video'];
    subVideo = json['sub_video'];
    title = json['title'];
    desc = json['desc'];
    image = json['image'];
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
    data['primary_video'] = primaryVideo;
    data['sub_video'] = subVideo;
    data['title'] = title;
    data['desc'] = desc;
    data['image'] = image;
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

  Albums({this.albumsId, this.name, this.url});

  Albums.fromJson(Map<String, dynamic> json) {
    albumsId = json['albums_id'];
    name = json['name'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['albums_id'] = albumsId;
    data['name'] = name;
    data['url'] = url;
    return data;
  }
}
