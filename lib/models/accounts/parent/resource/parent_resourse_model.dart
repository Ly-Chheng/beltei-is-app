class ParentResourceModel {
  int? code;
  String? description;
  List<Data>? data;

  ParentResourceModel({this.code, this.description, this.data});

  ParentResourceModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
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
    data['description'] = description;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? poster;
  String? posterImage;
  String? title;
  String? date;
  String? type;
  String? url;
  String? youtubeId;
  String? thumbnail;
  String? description;

  Data({this.id, this.poster, this.posterImage, this.title, this.date, this.type, this.url, this.youtubeId, this.thumbnail, this.description});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    poster = json['poster'];
    posterImage = json['poster_image'];
    title = json['title'];
    date = json['date'];
    type = json['type'];
    url = json['url'];
    youtubeId = json['youtube_id'];
    thumbnail = json['thumbnail'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['poster'] = poster;
    data['poster_image'] = posterImage;
    data['title'] = title;
    data['date'] = date;
    data['type'] = type;
    data['url'] = url;
    data['youtube_id'] = youtubeId;
    data['thumbnail'] = thumbnail;
    data['description'] = description;
    return data;
  }
}
