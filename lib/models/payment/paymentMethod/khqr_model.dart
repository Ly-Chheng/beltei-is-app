class KHQRModel {
  int? code;
  String? message;
  Data? data;

  KHQRModel({this.code, this.message, this.data});

  KHQRModel.fromJson(Map<String, dynamic> json) {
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
  String? tranId;
  String? url;

  Data({this.tranId, this.url});

  Data.fromJson(Map<String, dynamic> json) {
    tranId = json['tran_id'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tran_id'] = tranId;
    data['url'] = url;
    return data;
  }
}
