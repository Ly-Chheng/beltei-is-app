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
  List<Subjects>? subjects;

  Data({this.subTypeId, this.subTypeTitle, this.subjects});

  Data.fromJson(Map<String, dynamic> json) {
    subTypeId = json['sub_type_id'];
    subTypeTitle = json['sub_type_title'];
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sub_type_id'] = subTypeId;
    data['sub_type_title'] = subTypeTitle;
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  int? id;
  dynamic lessonId;
  String? subject;
  String? lesson;
  String? images;
  String? thumbnail;
  String? videos;
  dynamic duration;
  int? bookmarks;
  dynamic isDemo;
  int? isExtra;
  dynamic watch;
  dynamic progress;

  Subjects({
    this.id,
    this.lessonId,
    this.subject,
    this.lesson,
    this.images,
    this.thumbnail,
    this.videos,
    this.duration,
    this.bookmarks,
    this.isDemo,
    this.isExtra,
    this.watch,
    this.progress,
  });

  Subjects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    lessonId = json['lesson_id'];
    subject = json['subject'];
    lesson = json['lesson'];
    images = json['images'];
    thumbnail = json['thumbnail'];
    videos = json['videos'];
    duration = json['duration'];
    bookmarks = json['bookmarks'];
    isDemo = json['is_demo'];
    isExtra = json['is_extra'];
    watch = json['watch'];
    progress = json['progress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['lesson_id'] = lessonId;
    data['subject'] = subject;
    data['lesson'] = lesson;
    data['images'] = images;
    data['thumbnail'] = thumbnail;
    data['videos'] = videos;
    data['duration'] = duration;
    data['bookmarks'] = bookmarks;
    data['is_demo'] = isDemo;
    data['is_extra'] = isExtra;
    data['watch'] = watch;
    data['progress'] = progress;
    return data;
  }
}
