class CountViewNewsModel {
  int? code;
  String? message;
  Data? data;

  CountViewNewsModel({this.code, this.message, this.data});

  CountViewNewsModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? view;

  Data({this.view});

  Data.fromJson(Map<String, dynamic> json) {
    view = json['view'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['view'] = view;
    return data;
  }
}
