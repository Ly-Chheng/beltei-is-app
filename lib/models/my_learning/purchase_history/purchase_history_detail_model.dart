class PurchaseHistoryDetailModel {
  int? code;
  String? message;
  Data? data;

  PurchaseHistoryDetailModel({this.code, this.message, this.data});

  PurchaseHistoryDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? transactionId;
  String? invoice;
  String? purchasedAt;
  String? paymentMethod;
  String? totalAmount;
  String? totalDiscount;
  String? status;
  String? term;
  String? title;
  String? image;
  List<Subject>? subject;

  Data({
    this.paymentId,
    this.transactionId,
    this.invoice,
    this.purchasedAt,
    this.paymentMethod,
    this.totalAmount,
    this.totalDiscount,
    this.status,
    this.term,
    this.title,
    this.image,
    this.subject,
  });

  Data.fromJson(Map<String, dynamic> json) {
    paymentId = json['payment_id'];
    transactionId = json['transaction_id'] ?? '';
    invoice = json['invoice'];
    purchasedAt = json['purchased_at'];
    paymentMethod = json['payment_method'];
    totalAmount = json['total_amount'];
    totalDiscount = json['total_discount'];
    status = json['status'];
    term = json['term'];
    title = json['title'];
    image = json['image'];
    if (json['subject'] != null) {
      subject = <Subject>[];
      json['subject'].forEach((v) {
        subject!.add(Subject.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payment_id'] = paymentId;
    data['transaction_id'] = transactionId;
    data['invoice'] = invoice;
    data['purchased_at'] = purchasedAt;
    data['payment_method'] = paymentMethod;
    data['total_amount'] = totalAmount;
    data['total_discount'] = totalDiscount;
    data['status'] = status;
    data['term'] = term;
    data['title'] = title;
    data['image'] = image;
    if (subject != null) {
      data['subject'] = subject!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subject {
  int? id;
  String? title;

  Subject({this.id, this.title});

  Subject.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    return data;
  }
}
