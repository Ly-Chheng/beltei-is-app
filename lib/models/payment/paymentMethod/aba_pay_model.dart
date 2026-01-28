class ABAPayModel {
  int? code;
  String? message;
  Data? data;

  ABAPayModel({this.code, this.message, this.data});

  ABAPayModel.fromJson(Map<String, dynamic> json) {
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
  String? abapayDeeplink;
  String? appStore;
  String? playStore;

  Data({this.tranId, this.abapayDeeplink, this.appStore, this.playStore});

  Data.fromJson(Map<String, dynamic> json) {
    tranId = json['tran_id'];
    abapayDeeplink = json['abapay_deeplink'];
    appStore = json['app_store'];
    playStore = json['play_store'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tran_id'] = tranId;
    data['abapay_deeplink'] = abapayDeeplink;
    data['app_store'] = appStore;
    data['play_store'] = playStore;
    return data;
  }
}
