class SubjectModel {
  int? code;
  String? message;
  List<Data>? data;

  SubjectModel({this.code, this.message, this.data});

  SubjectModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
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
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? subTypeId;
  String? subTypeTitle;
  int? visible;
  bool? isExtra;
  List<Subjects>? subjects;

  Data({this.subTypeId, this.subTypeTitle, this.visible, this.isExtra, this.subjects});

  Data.fromJson(Map<String, dynamic> json) {
    subTypeId = json['sub_type_id'];
    subTypeTitle = json['sub_type_title'];
    visible = json['visible'];
    isExtra = json['is_extra'];
    if (json['courses'] != null) {
      subjects = <Subjects>[];
      json['courses'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sub_type_id'] = subTypeId;
    data['sub_type_title'] = subTypeTitle;
    data['visible'] = visible;
    data['is_extra'] = isExtra;
    if (subjects != null) {
      data['courses'] = subjects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  int? id;
  int? subCategoryId;
  String? title;
  String? duration;
  bool? isFavorite;
  String? image;
  int? free;
  double? progress;
  String? completed;

  Subjects({
    this.id,
    this.subCategoryId,
    this.title,
    this.duration,
    this.isFavorite,
    this.image,
    this.free,
    this.progress,
    this.completed,
  });

  Subjects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subCategoryId = json['sub_category_id'];
    title = json['title'];
    duration = json['duration'];
    isFavorite = json['is_favorite'];
    image = json['image'];
    free = json['free'];
    progress = json['progress'] != null ? double.tryParse(json['progress'].toString()) : 0.0;
    completed = json['completed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sub_category_id'] = subCategoryId;
    data['title'] = title;
    data['duration'] = duration;
    data['is_favorite'] = isFavorite;
    data['image'] = image;
    data['free'] = free;
    data['progress'] = progress;
    data['completed'] = completed;
    return data;
  }
}
