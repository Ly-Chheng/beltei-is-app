class MessageResponseModel {
  int? code;
  String? message;
  String? description;
  String? bookmarked;

  MessageResponseModel({this.code, this.message, this.description, this.bookmarked});

  MessageResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'] ?? json['description'];
    bookmarked = json['bookmarked'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    data['description'] = description;
    data['bookmarked'] = bookmarked;
    return data;
  }
}
