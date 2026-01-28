class MainProgramModel {
  int? code;
  String? message;
  List<DataCategories>? data;

  MainProgramModel({this.code, this.message, this.data});

  MainProgramModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DataCategories>[];
      json['data'].forEach((v) {
        data!.add(DataCategories.fromJson(v));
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

class DataCategories {
  int? id;
  String? title;
  String? color;
  String? remark;
  String? icon;
  int? totalCourses;

  DataCategories({this.id, this.title, this.color, this.remark, this.icon, this.totalCourses});

  DataCategories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    color = json['color'];
    remark = json['remark'];
    totalCourses = json['total_courses'];
    icon = json['icon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['color'] = color;
    data['remark'] = remark;
    data['total_courses'] = totalCourses;
    data['icon'] = icon;
    return data;
  }
}
