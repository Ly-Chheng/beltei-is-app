class VideoLessonModel {
  int? code;
  String? message;
  List<Data>? data;
  int? total;

  VideoLessonModel({this.code, this.message, this.data, this.total});

  VideoLessonModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? thumbnail;
  String? videos;
  dynamic youtubeId;
  int? order;
  int? status;
  int? active;
  bool? access;
  bool? paid;
  int? duration;
  String? type;
  int? isWatched;

  Data({this.id, this.title, this.thumbnail, this.videos, this.youtubeId, this.order, this.status, this.active, this.access, this.paid, this.duration, this.type, this.isWatched});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    thumbnail = json['thumbnail'];
    videos = json['videos'];
    youtubeId = json['youtube_id'];
    order = json['order'];
    status = json['status'];
    active = json['active'];
    access = json['access'];
    paid = json['paid'];
    duration = json['duration'];
    type = json['type'];
    isWatched = json['isWatched'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['thumbnail'] = thumbnail;
    data['videos'] = videos;
    data['youtube_id'] = youtubeId;
    data['order'] = order;
    data['status'] = status;
    data['active'] = active;
    data['access'] = access;
    data['paid'] = paid;
    data['duration'] = duration;
    data['type'] = type;
    data['isWatched'] = isWatched;
    return data;
  }
}
