class StudentPaymentHistoryModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentPaymentHistoryModel({this.code, this.description, this.data});

  StudentPaymentHistoryModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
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
    data['description'] = description;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? studentId;
  String? studentCode;
  String? studentName;
  String? studentImage;
  String? invoiceId;
  String? invoiceDate;
  String? invoiceNumber;
  String? invoiceCurrency;
  bool? isPaid;
  String? paymentNumber;
  String? invoiceCurrencySymbol;
  String? invoiceStatus;
  String? invoiceAmount;
  List<Items>? items;

  Data({
    this.studentId,
    this.studentCode,
    this.studentName,
    this.studentImage,
    this.invoiceId,
    this.invoiceDate,
    this.invoiceNumber,
    this.invoiceCurrency,
    this.isPaid,
    this.paymentNumber,
    this.invoiceCurrencySymbol,
    this.invoiceStatus,
    this.invoiceAmount,
    this.items,
  });

  Data.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    studentCode = json['student_code'];
    studentName = json['student_name'];
    studentImage = json['student_image'];
    invoiceId = json['invoice_id'];
    invoiceDate = json['invoice_date'];
    invoiceNumber = json['invoice_number'];
    invoiceCurrency = json['invoice_currency'];
    isPaid = json['is_paid'];
    paymentNumber = json['payment_number'];
    invoiceCurrencySymbol = json['invoice_currency_symbol'];
    invoiceStatus = json['invoice_status'];
    invoiceAmount = json['invoice_amount'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['student_code'] = studentCode;
    data['student_name'] = studentName;
    data['student_image'] = studentImage;
    data['invoice_id'] = invoiceId;
    data['invoice_date'] = invoiceDate;
    data['invoice_number'] = invoiceNumber;
    data['invoice_currency'] = invoiceCurrency;
    data['is_paid'] = isPaid;
    data['payment_number'] = paymentNumber;
    data['invoice_currency_symbol'] = invoiceCurrencySymbol;
    data['invoice_status'] = invoiceStatus;
    data['invoice_amount'] = invoiceAmount;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? itemDescription;
  String? itemQuantity;
  String? itemPrice;
  String? itemDiscount;
  String? itemAmount;
  String? itemCurrency;
  String? itemCurrencySymbol;
  String? invoiceStatus;

  Items({
    this.itemDescription,
    this.itemQuantity,
    this.itemPrice,
    this.itemDiscount,
    this.itemAmount,
    this.itemCurrency,
    this.itemCurrencySymbol,
    this.invoiceStatus,
  });

  Items.fromJson(Map<String, dynamic> json) {
    itemDescription = json['item_description'];
    itemQuantity = json['item_quantity'];
    itemPrice = json['item_price'];
    itemDiscount = json['item_discount'];
    itemAmount = json['item_amount'];
    itemCurrency = json['item_currency'];
    itemCurrencySymbol = json['item_currency_symbol'];
    invoiceStatus = json['invoice_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['item_description'] = itemDescription;
    data['item_quantity'] = itemQuantity;
    data['item_price'] = itemPrice;
    data['item_discount'] = itemDiscount;
    data['item_amount'] = itemAmount;
    data['item_currency'] = itemCurrency;
    data['item_currency_symbol'] = itemCurrencySymbol;
    data['invoice_status'] = invoiceStatus;
    return data;
  }
}
