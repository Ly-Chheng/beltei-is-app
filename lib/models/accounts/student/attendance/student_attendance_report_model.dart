class StudentAttendanceReportModel {
  int? code;
  String? description;
  Data? data;

  StudentAttendanceReportModel({this.code, this.description, this.data});

  StudentAttendanceReportModel.fromJson(Map<String, dynamic> json) {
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
  String? late;
  String? permission;
  String? attend;
  String? absent;
  int? totalAbsent;
  String? mainProgram;
  String? mainProgramName;
  String? className;
  String? report;
  String? start;
  String? end;
  List<Attendants>? attendants;

  Data({
    this.late,
    this.permission,
    this.attend,
    this.absent,
    this.totalAbsent,
    this.mainProgram,
    this.mainProgramName,
    this.className,
    this.report,
    this.start,
    this.end,
    this.attendants,
  });

  Data.fromJson(Map<String, dynamic> json) {
    late = json['late'];
    permission = json['permission'];
    attend = json['attend'];
    absent = json['absent'];
    totalAbsent = json['total_absent'];
    mainProgram = json['main_program'];
    mainProgramName = json['main_program_name'];
    className = json['class_name'];
    report = json['report'];
    start = json['start'];
    end = json['end'];
    if (json['attendants'] != null) {
      attendants = <Attendants>[];
      json['attendants'].forEach((v) {
        attendants!.add(Attendants.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['late'] = late;
    data['permission'] = permission;
    data['attend'] = attend;
    data['absent'] = absent;
    data['total_absent'] = totalAbsent;
    data['main_program'] = mainProgram;
    data['main_program_name'] = mainProgramName;
    data['class_name'] = className;
    data['report'] = report;
    data['start'] = start;
    data['end'] = end;
    if (attendants != null) {
      data['attendants'] = attendants!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Attendants {
  String? date;
  String? status;
  String? timeIn;
  String? timeOut;

  Attendants({this.date, this.status, this.timeIn, this.timeOut});

  Attendants.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    status = json['status'];
    timeIn = json['time_in'];
    timeOut = json['time_out'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['status'] = status;
    data['time_in'] = timeIn;
    data['time_out'] = timeOut;
    return data;
  }
}
