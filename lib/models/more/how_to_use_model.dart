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
  String? thumbnail;
  dynamic remark;
  int? orderby;
  String? videos;

  Data({this.id, this.title, this.thumbnail, this.remark, this.orderby, this.videos});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    thumbnail = json['thumbnail'];
    remark = json['remark'];
    orderby = json['orderby'];
    videos = json['videos'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['thumbnail'] = thumbnail;
    data['remark'] = remark;
    data['orderby'] = orderby;
    data['videos'] = videos;
    return data;
  }
}
