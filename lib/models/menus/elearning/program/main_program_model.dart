class MainProgramModel {
  int? code;
  String? message;
  List<MainProgramData>? data;

  MainProgramModel({this.code, this.message, this.data});

  MainProgramModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <MainProgramData>[];
      json['data'].forEach((v) {
        data!.add(MainProgramData.fromJson(v));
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

class MainProgramData {
  int? id;
  String? title;
  String? color;
  int? orderby;
  String? images;

  MainProgramData({this.id, this.title, this.color, this.orderby, this.images});

  MainProgramData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    color = json['color'];
    orderby = json['orderby'];
    images = json['images'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['color'] = color;
    data['orderby'] = orderby;
    data['images'] = images;
    return data;
  }
}
