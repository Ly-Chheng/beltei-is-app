class FAQsModel {
  int? code;
  String? description;
  List<Data>? data;

  FAQsModel({this.code, this.description, this.data});

  FAQsModel.fromJson(Map<String, dynamic> json) {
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
  String? categoryId;
  String? faqId;
  String? question;
  String? answer;

  Data({this.categoryId, this.faqId, this.question, this.answer});

  Data.fromJson(Map<String, dynamic> json) {
    categoryId = json['category_id'];
    faqId = json['faq_id'];
    question = json['question'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['category_id'] = categoryId;
    data['faq_id'] = faqId;
    data['question'] = question;
    data['answer'] = answer;
    return data;
  }
}
