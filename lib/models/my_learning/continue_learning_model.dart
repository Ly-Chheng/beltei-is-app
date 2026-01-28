// ignore_for_file: unnecessary_new

class ContinueLearningModel {
  int? code;
  String? message;
  Data? data;

  ContinueLearningModel({this.code, this.message, this.data});

  ContinueLearningModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? courseId;
  String? courseTitle;
  int? videoId;
  int? totalVideo;
  int? watchedVideo;
  String? progress;
  bool? isEnrolled;
  int? isFree;
  String? image;

  Data({
    this.courseId,
    this.courseTitle,
    this.videoId,
    this.totalVideo,
    this.watchedVideo,
    this.progress,
    this.isEnrolled,
    this.image,
    this.isFree,
  });

  Data.fromJson(Map<String, dynamic> json) {
    courseId = json['course_id'];
    courseTitle = json['course_title'];
    videoId = json['video_id'];
    totalVideo = json['total_video'];
    watchedVideo = json['watched_video'];
    progress = json['progress'];
    isEnrolled = json['is_enrolled'];
    image = json['image'];
    isFree = json['free'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['course_id'] = courseId;
    data['course_title'] = courseTitle;
    data['video_id'] = videoId;
    data['total_video'] = totalVideo;
    data['watched_video'] = watchedVideo;
    data['progress'] = progress;
    data['is_enrolled'] = isEnrolled;
    data['image'] = image;
    data['free'] = isFree;
    return data;
  }
}
