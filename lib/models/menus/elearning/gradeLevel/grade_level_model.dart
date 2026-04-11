class GradeLevelModel {
  int? code;
  String? message;
  List<GradeLevelData>? data;

  GradeLevelModel({this.code, this.message, this.data});

  GradeLevelModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <GradeLevelData>[];
      json['data'].forEach((v) {
        data!.add(GradeLevelData.fromJson(v));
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

class GradeLevelData {
  int? subProId;
  String? subPro;
  String? subProImage;
  List<Courses>? courses;

  GradeLevelData({this.subProId, this.subPro, this.subProImage, this.courses});

  GradeLevelData.fromJson(Map<String, dynamic> json) {
    subProId = json['sub_pro_id'];
    subPro = json['sub_pro'];
    subProImage = json['sub_pro_image'];
    if (json['courses'] != null) {
      courses = <Courses>[];
      json['courses'].forEach((v) {
        courses!.add(Courses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sub_pro_id'] = subProId;
    data['sub_pro'] = subPro;
    data['sub_pro_image'] = subProImage;
    if (courses != null) {
      data['courses'] = courses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Courses {
  int? id;
  String? title;
  String? images;
  bool? paid;

  Courses({this.id, this.title, this.images, this.paid});

  Courses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    images = json['images'];
    paid = json['paid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['images'] = images;
    data['paid'] = paid;
    return data;
  }
}
