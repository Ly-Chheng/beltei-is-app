class ContactModel {
  int? code;
  String? message;
  List<Data>? data;
  int? total;

  ContactModel({this.code, this.message, this.data, this.total});

  ContactModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? description;
  String? tel;
  String? mobile;
  int? faceId;
  String? email;
  String? directions;
  int? orderby;
  String? images;

  Data({this.id, this.title, this.description, this.tel, this.mobile, this.faceId, this.email, this.directions, this.orderby, this.images});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    tel = json['tel'];
    mobile = json['mobile'];
    faceId = json['face_id'];
    email = json['email'];
    directions = json['directions'];
    orderby = json['orderby'];
    images = json['images'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['tel'] = tel;
    data['mobile'] = mobile;
    data['face_id'] = faceId;
    data['email'] = email;
    data['directions'] = directions;
    data['orderby'] = orderby;
    data['images'] = images;
    return data;
  }
}
