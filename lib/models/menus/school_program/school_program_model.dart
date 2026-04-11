// ignore_for_file: unnecessary_new

class SchoolProgramModel {
  int? code;
  String? message;
  List<Data>? data;

  SchoolProgramModel({this.code, this.message, this.data});

  SchoolProgramModel.fromJson(Map<String, dynamic> json) {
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
  String? link;
  String? images;
  String? booklet;

  Data({this.id, this.title, this.description, this.link, this.images, this.booklet});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    link = json['link'];
    images = json['images'];
    booklet = json['booklet'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['link'] = link;
    data['images'] = images;
    data['booklet'] = booklet;
    return data;
  }
}
