class AboutUsModel {
  int? code;
  String? message;
  List<Data>? data;

  AboutUsModel({this.code, this.message, this.data});

  AboutUsModel.fromJson(Map<String, dynamic> json) {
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
  String? titleKh;
  String? descKh;
  String? telegram;
  String? email;
  int? status;
  String? titleEng;
  String? descEng;

  Data({this.id, this.titleKh, this.descKh, this.telegram, this.email, this.status, this.titleEng, this.descEng});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    titleKh = json['title_kh'];
    descKh = json['desc_kh'];
    telegram = json['telegram'];
    email = json['email'];
    status = json['status'];
    titleEng = json['title_eng'];
    descEng = json['desc_eng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title_kh'] = titleKh;
    data['desc_kh'] = descKh;
    data['telegram'] = telegram;
    data['email'] = email;
    data['status'] = status;
    data['title_eng'] = titleEng;
    data['desc_eng'] = descEng;
    return data;
  }
}
