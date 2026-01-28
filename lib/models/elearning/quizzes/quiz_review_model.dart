class QuizReviewModel {
  int? code;
  String? message;
  List<Question>? data; // Changed from Data? to List<Question>?

  QuizReviewModel({this.code, this.message, this.data});

  QuizReviewModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Question>[];
      json['data'].forEach((v) {
        data!.add(Question.fromJson(v));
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

class Question {
  int? questionId;
  String? label;
  String? questionTitle;
  String? image;
  String? audio;
  int? questionType;
  int? studentScore;
  int? questionScore;
  int? mainprogramId;
  dynamic studentAnswer; // Can be int, List<int>, or List<StudentAnswerMatch>
  dynamic correctAnswer; // Can be int, List<int>, or List<CorrectAnswerMatch>
  List<Option>? options;

  Question({
    this.questionId,
    this.label,
    this.questionTitle,
    this.image,
    this.audio,
    this.questionType,
    this.studentScore,
    this.questionScore,
    this.mainprogramId,
    this.studentAnswer,
    this.correctAnswer,
    this.options,
  });

  Question.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    label = json['label'];
    questionTitle = json['question_title'];
    image = json['image'];
    audio = json['audio'];
    questionType = json['question_type'];
    studentScore = json['student_score'];
    questionScore = json['question_score'];
    mainprogramId = json['mainprogram_id'];

    // Handle studentAnswer and correctAnswer which can be int, List<int>, or List<Map>
    if (json['question_type'] == 4) {
      // Type 4: Matching question
      if (json['student_answer'] is List) {
        studentAnswer = (json['student_answer'] as List).map((e) => StudentAnswerMatch.fromJson(e)).toList();
      } else {
        studentAnswer = json['student_answer'];
      }
      if (json['correct_answer'] is List) {
        correctAnswer = (json['correct_answer'] as List).map((e) => CorrectAnswerMatch.fromJson(e)).toList();
      } else {
        correctAnswer = json['correct_answer'];
      }
    } else {
      // Type 1, 2, 3, 5: Single ID or List of IDs
      studentAnswer = json['student_answer'];
      correctAnswer = json['correct_answer'];
    }

    if (json['options'] != null) {
      options = <Option>[];
      json['options'].forEach((v) {
        options!.add(Option.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['question_id'] = questionId;
    data['label'] = label;
    data['question_title'] = questionTitle;
    data['image'] = image;
    data['audio'] = audio;
    data['question_type'] = questionType;
    data['student_score'] = studentScore;
    data['question_score'] = questionScore;
    data['mainprogram_id'] = questionScore;

    // Serialize studentAnswer and correctAnswer
    if (questionType == 4) {
      data['student_answer'] = (studentAnswer is List) ? (studentAnswer as List).map((v) => (v as StudentAnswerMatch).toJson()).toList() : studentAnswer;
      data['correct_answer'] = (correctAnswer is List) ? (correctAnswer as List).map((v) => (v as CorrectAnswerMatch).toJson()).toList() : correctAnswer;
    } else {
      data['student_answer'] = studentAnswer;
      data['correct_answer'] = correctAnswer;
    }

    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// class Option {
//   int? optionId;
//   String? titleOption;
//   int? order;
//   List<dynamic>? titleRight;
//   String? titleLeft;
//   String? imageLeft;
//   String? imageRight;

//   Option({
//     this.optionId,
//     this.titleOption,
//     this.order,
//     this.titleLeft,
//     this.titleRight,
//     this.imageLeft,
//     this.imageRight,
//   });

//   Option.fromJson(Map<String, dynamic> json) {
//     optionId = json['option_id'];
//     titleOption = json['title_option'];
//     order = json['order'];
//     titleLeft = json['title_left'];
//     titleRight = json['title_right'] != null ? (json['title_right'].cast<String>()).map((e) => e.toString()).toList() : null;
//     // titleRight = json['title_right'].cast<String>();
//     imageLeft = json['image'];
//     imageRight = json['image_right'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['option_id'] = optionId;
//     data['title_option'] = titleOption;
//     data['order'] = order;
//     data['title_left'] = titleLeft;
//     data['title_right'] = titleRight;
//     data['image'] = imageLeft;
//     data['image_right'] = imageRight;
//     return data;
//   }
// }

class Option {
  int? optionId;
  String? titleLeft;
  List<String>? titleRight;
  String? titleOption;
  int? order;
  String? imageLeft;
  String? imageRight;

  Option({this.optionId, this.titleLeft, this.titleRight, this.titleOption, this.order, this.imageLeft, this.imageRight});

  Option.fromJson(Map<String, dynamic> json) {
    optionId = json['option_id'];
    titleLeft = json['title_left'];

    if (json['title_right'] != null) {
      if (json['title_right'] is String) {
        titleRight = [json['title_right']];
      } else if (json['title_right'] is List) {
        titleRight = List<String>.from(json['title_right']);
      }
    } else {
      titleRight = null;
    }

    // titleRight = json['title_right'].cast<String>();
    order = json['order'];
    titleOption = json['title_option'];
    imageLeft = json['image'];
    imageRight = json['image_right'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['option_id'] = optionId;
    data['title_left'] = titleLeft;
    data['title_right'] = titleRight;
    data['title_option'] = titleOption;
    data['order'] = order;
    data['image'] = imageLeft;
    data['image_right'] = imageRight;
    return data;
  }
}

class StudentAnswerMatch {
  String? titleLeft;
  String? titleRight;
  String? imageRight;
  String? imageLeft;

  StudentAnswerMatch({this.titleLeft, this.titleRight, this.imageRight, this.imageLeft});

  StudentAnswerMatch.fromJson(Map<String, dynamic> json) {
    titleLeft = json['title_left'];
    titleRight = json['title_right'];
    imageRight = json['image_right'];
    imageLeft = json['image_left'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title_left'] = titleLeft;
    data['title_right'] = titleRight;
    data['image_right'] = imageRight;
    data['image_left'] = imageLeft;
    return data;
  }
}

// Separate models for the list items in correct_answer for question_type 4 (Matching)
class CorrectAnswerMatch {
  dynamic titleLeft; // Can be int or String
  String? titleRight;
  String? imageRight;
  String? imageLeft;

  CorrectAnswerMatch({this.titleLeft, this.titleRight, this.imageRight, this.imageLeft});

  CorrectAnswerMatch.fromJson(Map<String, dynamic> json) {
    titleLeft = json['title_left'];
    titleRight = json['title_right'];
    imageRight = json['image_right'];
    imageLeft = json['image_left'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title_left'] = titleLeft;
    data['title_right'] = titleRight;
    data['image_right'] = imageRight;
    data['image_left'] = imageLeft;
    return data;
  }
}
