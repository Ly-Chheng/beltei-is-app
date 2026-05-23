class ParentHistoryTransactionModel {
  int? code;
  String? description;
  List<Data>? data;

  ParentHistoryTransactionModel({this.code, this.description, this.data});

  ParentHistoryTransactionModel.fromJson(Map<String, dynamic> json) {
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
  String? date;
  List<Items>? items;

  Data({this.date, this.items});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  String? transactionId;
  String? transactionTitle;
  String? transactionNo;
  String? transactionType;
  String? transactionDate;
  String? amount;
  String? amountUsd;
  String? fromAccountName;
  String? toAccountName;
  String? exchangeRate;
  String? currency;
  String? remark;

  Items({this.transactionId, this.transactionTitle, this.transactionNo, this.transactionType, this.transactionDate, this.amount, this.amountUsd, this.fromAccountName, this.toAccountName, this.exchangeRate, this.currency, this.remark});

  Items.fromJson(Map<String, dynamic> json) {
    transactionId = json['transaction_id'];
    transactionTitle = json['transaction_title'];
    transactionNo = json['transaction_no'];
    transactionType = json['transaction_type'];
    transactionDate = json['transaction_date'];
    amount = json['amount'];
    amountUsd = json['amount_usd'];
    fromAccountName = json['from_account_name'];
    toAccountName = json['to_account_name'];
    exchangeRate = json['exchange_rate'];
    currency = json['currency'];
    remark = json['remark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['transaction_id'] = transactionId;
    data['transaction_title'] = transactionTitle;
    data['transaction_no'] = transactionNo;
    data['transaction_type'] = transactionType;
    data['transaction_date'] = transactionDate;
    data['amount'] = amount;
    data['amount_usd'] = amountUsd;
    data['from_account_name'] = fromAccountName;
    data['to_account_name'] = toAccountName;
    data['exchange_rate'] = exchangeRate;
    data['currency'] = currency;
    data['remark'] = remark;
    return data;
  }
}
