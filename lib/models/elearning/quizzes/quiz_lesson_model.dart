class QuizLessonModel {
  int? code;
  String? message;
  List<QuizLessonData>? data;
  Meta? meta;

  QuizLessonModel({this.code, this.message, this.data, this.meta});

  QuizLessonModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <QuizLessonData>[];
      json['data'].forEach((v) {
        data!.add(QuizLessonData.fromJson(v));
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

class QuizLessonData {
  int? lessonId;
  int? subCategoryId;
  String? lessonTitle;
  int? totalQuestion;
  int? totalScores;
  int? resultScores;
  String? duration;
  int? completedQuestions;
  String? progress;
  String? status;

  QuizLessonData({this.lessonId, this.subCategoryId, this.lessonTitle, this.totalQuestion, this.totalScores, this.resultScores, this.duration, this.completedQuestions, this.progress, this.status});

  QuizLessonData.fromJson(Map<String, dynamic> json) {
    lessonId = json['lesson_id'];
    subCategoryId = json['sub_category_id'];
    lessonTitle = json['lesson_title'];
    totalQuestion = json['total_question'];
    totalScores = json['total_scores'];
    resultScores = json['result_scores'];
    duration = json['duration'] is int ? json['duration'].toString() : json['duration'];
    completedQuestions = json['completed_questions'];
    progress = json['progress'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lesson_id'] = lessonId;
    data['sub_category_id'] = subCategoryId;
    data['lesson_title'] = lessonTitle;
    data['total_question'] = totalQuestion;
    data['total_scores'] = totalScores;
    data['result_scores'] = resultScores;
    data['duration'] = duration;
    data['completed_questions'] = completedQuestions;
    data['progress'] = progress;
    data['status'] = status;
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
