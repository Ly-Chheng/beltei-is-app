class ParentBalanceModel {
  int? code;
  String? description;
  Data? data;

  ParentBalanceModel({this.code, this.description, this.data});

  ParentBalanceModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    description = json['description'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['description'] = description;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Family? family;
  List<Children>? student;

  Data({this.family, this.student});

  Data.fromJson(Map<String, dynamic> json) {
    family = json['family'] != null ? Family.fromJson(json['family']) : null;
    if (json['student'] != null) {
      student = <Children>[];
      json['student'].forEach((v) {
        student!.add(Children.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (family != null) {
      data['family'] = family!.toJson();
    }
    if (student != null) {
      data['student'] = student!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Family {
  String? familyCode;
  String? familyName;
  String? familyImage;
  String? currency;
  String? currencySymbol;
  String? exchangeRate;
  String? account;
  String? accountId;
  String? familyPoint;
  String? familyBalance;

  Family({this.familyCode, this.familyName, this.familyImage, this.currency, this.currencySymbol, this.exchangeRate, this.account, this.accountId, this.familyPoint, this.familyBalance});

  Family.fromJson(Map<String, dynamic> json) {
    familyCode = json['family_code'];
    familyName = json['family_name'];
    familyImage = json['family_image'];
    currency = json['currency'];
    currencySymbol = json['currency_symbol'];
    exchangeRate = json['exchange_rate'];
    account = json['account'];
    accountId = json['account_id'];
    familyPoint = json['family_point'];
    familyBalance = json['family_balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['family_code'] = familyCode;
    data['family_name'] = familyName;
    data['family_image'] = familyImage;
    data['currency'] = currency;
    data['currency_symbol'] = currencySymbol;
    data['exchange_rate'] = exchangeRate;
    data['account'] = account;
    data['account_id'] = accountId;
    data['family_point'] = familyPoint;
    data['family_balance'] = familyBalance;
    return data;
  }
}

class Children {
  String? studentId;
  String? studentCode;
  String? account;
  String? accountId;
  String? classId;
  String? studentName;
  String? className;
  String? studentImage;
  String? studentBalance;
  String? currency;
  String? currencySymbol;
  String? exchangeRate;
  String? studentPoint;

  Children({this.studentId, this.studentCode, this.account, this.accountId, this.classId, this.studentName, this.className, this.studentImage, this.studentBalance, this.currency, this.currencySymbol, this.exchangeRate, this.studentPoint});

  Children.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    studentCode = json['student_code'];
    account = json['account'];
    accountId = json['account_id'];
    classId = json['class_id'];
    studentName = json['student_name'];
    className = json['class_name'];
    studentImage = json['student_image'];
    studentBalance = json['student_balance'];
    currency = json['currency'];
    currencySymbol = json['currency_symbol'];
    exchangeRate = json['exchange_rate'];
    studentPoint = json['student_point'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['student_id'] = studentId;
    data['student_code'] = studentCode;
    data['account'] = account;
    data['account_id'] = accountId;
    data['class_id'] = classId;
    data['student_name'] = studentName;
    data['class_name'] = className;
    data['student_image'] = studentImage;
    data['student_balance'] = studentBalance;
    data['currency'] = currency;
    data['currency_symbol'] = currencySymbol;
    data['exchange_rate'] = exchangeRate;
    data['student_point'] = studentPoint;
    return data;
  }
}
