class StudentPaymentModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentPaymentModel({this.code, this.description, this.data});

  StudentPaymentModel.fromJson(Map<String, dynamic> json) {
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
  String? invoiceId;
  String? studentName;
  String? studentCode;
  String? studentImage;
  String? className;
  String? mainProgram;
  String? program;
  String? invoiceAmount;
  String? invoiceCurrency;

  Data({this.invoiceId, this.studentName, this.studentCode, this.studentImage, this.className, this.mainProgram, this.program, this.invoiceAmount, this.invoiceCurrency});

  Data.fromJson(Map<String, dynamic> json) {
    invoiceId = json['invoice_id'];
    studentName = json['student_name'];
    studentCode = json['student_code'];
    studentImage = json['student_image'];
    className = json['class_name'];
    mainProgram = json['main_program'];
    program = json['program'];
    invoiceAmount = json['invoice_amount'];
    invoiceCurrency = json['invoice_currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['invoice_id'] = invoiceId;
    data['student_name'] = studentName;
    data['student_code'] = studentCode;
    data['student_image'] = studentImage;
    data['class_name'] = className;
    data['main_program'] = mainProgram;
    data['program'] = program;
    data['invoice_amount'] = invoiceAmount;
    data['invoice_currency'] = invoiceCurrency;
    return data;
  }
}
