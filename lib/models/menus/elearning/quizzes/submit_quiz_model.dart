class SubmitQuizModel {
  int? code;
  String? message;
  Data? data;

  SubmitQuizModel({this.code, this.message, this.data});

  SubmitQuizModel.fromJson(Map<String, dynamic> json) {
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
  int? result;
  int? totalScore;

  Data({this.result, this.totalScore});

  Data.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    totalScore = json['total_score'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    data['total_score'] = totalScore;
    return data;
  }
}
