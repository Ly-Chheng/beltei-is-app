class StudentAttendanceModel {
  int? code;
  String? description;
  List<Data>? data;

  StudentAttendanceModel({this.code, this.description, this.data});

  StudentAttendanceModel.fromJson(Map<String, dynamic> json) {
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
  String? date;
  String? className;
  String? mainProgram;
  String? mainProgramName;
  String? mainProgramId;
  String? classId;
  String? attend;
  String? absentHasPermission;
  String? absentNoPermission;
  String? late;
  String? absent;
  String? timeIn;
  String? timeOut;
  String? status;
  String? start;
  String? end;

  Data({this.date, this.className, this.mainProgram, this.mainProgramName, this.mainProgramId, this.classId, this.attend, this.absentHasPermission, this.absentNoPermission, this.late, this.absent, this.timeIn, this.timeOut, this.status, this.start, this.end});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    className = json['class_name'];
    mainProgram = json['main_program'];
    mainProgramName = json['main_program_name'];
    mainProgramId = json['main_program_id'];
    classId = json['class_id'];
    attend = json['attend'];
    absentHasPermission = json['absent_has_permission'];
    absentNoPermission = json['absent_no_permission'];
    late = json['late'];
    absent = json['absent'];
    timeIn = json['time_in'];
    timeOut = json['time_out'];
    status = json['status'];
    start = json['start'];
    end = json['end'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['class_name'] = className;
    data['main_program'] = mainProgram;
    data['main_program_name'] = mainProgramName;
    data['main_program_id'] = mainProgramId;
    data['class_id'] = classId;
    data['attend'] = attend;
    data['absent_has_permission'] = absentHasPermission;
    data['absent_no_permission'] = absentNoPermission;
    data['late'] = late;
    data['absent'] = absent;
    data['time_in'] = timeIn;
    data['time_out'] = timeOut;
    data['status'] = status;
    data['start'] = start;
    data['end'] = end;
    return data;
  }
}
