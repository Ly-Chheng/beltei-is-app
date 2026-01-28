class MyLearningMenusModel {
  int? code;
  String? message;
  List<Data>? data;

  MyLearningMenusModel({this.code, this.message, this.data});

  MyLearningMenusModel.fromJson(Map<String, dynamic> json) {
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
  String? routeName;
  String? icon;
  int? status;

  Data({this.id, this.title, this.routeName, this.icon, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    routeName = json['routeName'];
    icon = json['icon'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['routeName'] = routeName;
    data['icon'] = icon;
    data['status'] = status;
    return data;
  }
}
