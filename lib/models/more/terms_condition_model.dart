class TermsConditionModel {
  int? code;
  String? message;
  Data? data;

  TermsConditionModel({this.code, this.message, this.data});

  TermsConditionModel.fromJson(Map<String, dynamic> json) {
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
  String? termCondition;
  String? privacy;

  Data({this.termCondition, this.privacy});

  Data.fromJson(Map<String, dynamic> json) {
    termCondition = json['term_condition'];
    privacy = json['privacy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['term_condition'] = termCondition;
    data['privacy'] = privacy;
    return data;
  }
}
