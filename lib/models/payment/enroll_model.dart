class EnrollNowModel {
  int? code;
  String? message;
  Data? data;

  EnrollNowModel({this.code, this.message, this.data});

  EnrollNowModel.fromJson(Map<String, dynamic> json) {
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
  int? paymentId;
  String? checkoutUrl;
  String? transactionId;
  String? instruction;

  Data({this.paymentId, this.checkoutUrl, this.transactionId, this.instruction});

  Data.fromJson(Map<String, dynamic> json) {
    paymentId = json['payment_id'];
    checkoutUrl = json['checkout_url'];
    transactionId = json['transaction_id'];
    instruction = json['instruction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payment_id'] = paymentId;
    data['checkout_url'] = checkoutUrl;
    data['transaction_id'] = transactionId;
    data['instruction'] = instruction;
    return data;
  }
}
