class NewsCategoryModel {
  int? code;
  String? message;
  List<Data>? data;

  NewsCategoryModel({this.code, this.message, this.data});

  NewsCategoryModel.fromJson(Map<String, dynamic> json) {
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
  String? acceptLanguage;
  int? countNews;

  Data({this.id, this.title, this.acceptLanguage, this.countNews});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    acceptLanguage = json['accept_language'];
    countNews = json['count_news'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['accept_language'] = acceptLanguage;
    data['count_news'] = countNews;
    return data;
  }
}
