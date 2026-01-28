class CheckoutModel {
  int? code;
  String? message;
  Data? data;

  CheckoutModel({this.code, this.message, this.data});

  CheckoutModel.fromJson(Map<String, dynamic> json) {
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
  String? qrString;
  String? abapayDeeplink;
  String? checkoutQrUrl;
  String? checkoutCardsUrl;

  Data({this.tranId, this.qrString, this.abapayDeeplink, this.checkoutQrUrl, this.checkoutCardsUrl});

  Data.fromJson(Map<String, dynamic> json) {
    tranId = json['tran_id'];
    qrString = json['qr_string'];
    abapayDeeplink = json['abapay_deeplink'];
    checkoutQrUrl = json['checkout_qr_url'];
    checkoutCardsUrl = json['checkout_card_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tran_id'] = tranId;
    data['qr_string'] = qrString;
    data['abapay_deeplink'] = abapayDeeplink;
    data['checkout_qr_url'] = checkoutQrUrl;
    data['checkout_card_url'] = checkoutCardsUrl;
    return data;
  }
}
