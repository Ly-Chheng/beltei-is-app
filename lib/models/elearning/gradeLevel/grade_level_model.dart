class GradeLevelModel {
  int? code;
  String? message;
  List<Data>? data;

  GradeLevelModel({this.code, this.message, this.data});

  GradeLevelModel.fromJson(Map<String, dynamic> json) {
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
  int? subProId;
  String? subPro;
  String? subProImage;
  List<Courses>? courses;

  Data({this.subProId, this.subPro, this.subProImage, this.courses});

  Data.fromJson(Map<String, dynamic> json) {
    subProId = json['sub_type_id'];
    subPro = json['sub_type'];
    subProImage = json['sub_type_image'];
    if (json['sub_categories'] != null) {
      courses = <Courses>[];
      json['sub_categories'].forEach((v) {
        courses!.add(Courses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sub_type_id'] = subProId;
    data['sub_type'] = subPro;
    data['sub_type_image'] = subProImage;
    if (courses != null) {
      data['sub_categories'] = courses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Courses {
  int? id;
  String? title;
  String? images;
  bool? paid;
  bool? scholarship;

  Courses({this.id, this.title, this.images, this.paid, this.scholarship});

  Courses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    images = json['image'];
    paid = json['paid'];
    scholarship = json['scholarship'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['image'] = images;
    data['paid'] = paid;
    data['scholarship'] = scholarship;
    return data;
  }
}
