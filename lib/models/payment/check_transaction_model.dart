class CheckTransactionModel {
  int? code;
  String? description;
  Data? data;

  CheckTransactionModel({this.code, this.description, this.data});

  CheckTransactionModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = description;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? status;
  String? tranId;

  Data({this.status, this.tranId});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    tranId = json['tran_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['tran_id'] = tranId;
    return data;
  }
}
