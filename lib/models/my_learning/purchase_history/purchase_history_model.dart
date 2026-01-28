class PurchaseHistoryModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  PurchaseHistoryModel({this.code, this.message, this.data, this.meta});

  PurchaseHistoryModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class Data {
  int? paymentId;
  String? invoice;
  String? totalAmount;
  String? totalDiscount;
  String? paymentMethod;
  String? status;
  String? createdAt;

  Data(
      {this.paymentId,
      this.invoice,
      this.totalAmount,
      this.totalDiscount,
      this.paymentMethod,
      this.status,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    paymentId = json['payment_id'];
    invoice = json['invoice'];
    totalAmount = json['total_amount'];
    totalDiscount = json['total_discount'];
    paymentMethod = json['payment_method'];
    status = json['status'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payment_id'] = paymentId;
    data['invoice'] = invoice;
    data['total_amount'] = totalAmount;
    data['total_discount'] = totalDiscount;
    data['payment_method'] = paymentMethod;
    data['status'] = status;
    data['created_at'] = createdAt;
    return data;
  }
}

class Meta {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Meta({this.currentPage, this.lastPage, this.perPage, this.total});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    data['last_page'] = lastPage;
    data['per_page'] = perPage;
    data['total'] = total;
    return data;
  }
}
