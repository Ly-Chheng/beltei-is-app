class StudentFavoriteModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  StudentFavoriteModel({this.code, this.message, this.data, this.meta});

  StudentFavoriteModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class Data {
  int? gradeLevelId;
  String? title;
  String? image;
  bool? paid;
  List<Courses>? courses;

  Data({this.gradeLevelId, this.title, this.image, this.paid, this.courses});

  Data.fromJson(Map<String, dynamic> json) {
    gradeLevelId = json['grade_level_id'];
    title = json['title'];
    image = json['image'];
    paid = json['paid'];
    if (json['courses'] != null) {
      courses = <Courses>[];
      json['courses'].forEach((v) {
        courses!.add(Courses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['grade_level_id'] = gradeLevelId;
    data['title'] = title;
    data['image'] = image;
    data['paid'] = paid;
    if (courses != null) {
      data['courses'] = courses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Courses {
  int? id;
  int? gradeLevelId;
  String? title;
  String? duration;
  String? image;
  int? free;

  Courses(
      {this.id,
      this.gradeLevelId,
      this.title,
      this.duration,
      this.image,
      this.free});

  Courses.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gradeLevelId = json['grade_level_id'];
    title = json['title'];
    duration = json['duration'];
    image = json['image'];
    free = json['free'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['grade_level_id'] = gradeLevelId;
    data['title'] = title;
    data['duration'] = duration;
    data['image'] = image;
    data['free'] = free;
    return data;
  }
}

class Meta {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  Meta({this.currentPage, this.lastPage, this.perPage, this.total});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    data['last_page'] = lastPage;
    data['per_page'] = perPage;
    data['total'] = total;
    return data;
  }
}
