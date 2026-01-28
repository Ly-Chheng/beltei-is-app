class VideoLessonModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  VideoLessonModel({this.code, this.message, this.data, this.meta});

  VideoLessonModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? course;
  String? title;
  int? second;
  String? duration;
  int? free;
  bool? paid;
  int? lastPosition;
  String? positionPercent;
  bool? isCompleted;
  bool? lastWatch;
  String? video;
  int? totalViews;
  String? thumbnail;
  bool? isReported;

  Data({
    this.id,
    this.course,
    this.title,
    this.second,
    this.duration,
    this.free,
    this.paid,
    this.lastPosition,
    this.positionPercent,
    this.isCompleted,
    this.lastWatch,
    this.video,
    this.totalViews,
    this.thumbnail,
    this.isReported,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    course = json['course']; 
    title = json['title'];
    second = json['second'];
    duration = json['duration'];
    free = json['free'];
    paid = json['paid'];
    lastPosition = json['last_position'];
    positionPercent = json['position_percent'];
    isCompleted = json['is_completed'];
    lastWatch = json['last_watch'];
    video = json['video'];
    totalViews = json['total_views'];
    thumbnail = json['thumbnail'];
    isReported = json['is_complaint'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['course'] = course;
    data['title'] = title;
    data['second'] = second;
    data['duration'] = duration;
    data['free'] = free;
    data['paid'] = paid;
    data['last_position'] = lastPosition;
    data['position_percent'] = positionPercent;
    data['is_completed'] = isCompleted;
    data['last_watch'] = lastWatch;
    data['video'] = video;
    data['total_views'] = totalViews;
    data['thumbnail'] = thumbnail;
    data['is_complaint'] = isReported;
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
