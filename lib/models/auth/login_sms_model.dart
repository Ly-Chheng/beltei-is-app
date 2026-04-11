class LoginSMSModel {
  int? code;
  String? description;
  String? token;

  LoginSMSModel({this.code, this.description, this.token});

  LoginSMSModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['description'] = description;
    data['token'] = token;
    return data;
  }
}

