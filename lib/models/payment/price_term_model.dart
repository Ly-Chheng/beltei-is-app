class PriceTermModel {
  int? code;
  String? message;
  List<Data>? data;

  PriceTermModel({this.code, this.message, this.data});

  PriceTermModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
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
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? priceId;
  int? termId;
  String? term;
  int? duration;
  int? isDefault;
  String? price;
  String? discount;
  String? finalPrice;

  Data({this.priceId, this.termId, this.term, this.duration, this.isDefault, this.price, this.discount, this.finalPrice});

  Data.fromJson(Map<String, dynamic> json) {
    priceId = json['price_id'];
    termId = json['term_id'];
    term = json['term'];
    duration = json['duration'];
    isDefault = json['default'];
    price = json['price'];
    discount = json['discount'] is String ? json['discount'] : json['discount'].toString();
    finalPrice = json['final_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['price_id'] = priceId;
    data['term_id'] = termId;
    data['term'] = term;
    data['duration'] = duration;
    data['default'] = isDefault;
    data['price'] = price;
    data['discount'] = discount;
    data['final_price'] = finalPrice;
    return data;
  }
}
