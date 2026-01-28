class QuizQuestionModel {
  int? code;
  String? message;
  List<Data>? data;

  QuizQuestionModel({this.code, this.message, this.data});

  QuizQuestionModel.fromJson(Map<String, dynamic> json) {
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
  int? typeId;
  String? typeLabel;
  int? questionId;
  String? image;
  String? audio;
  int? mainprogramId;
  String? label;
  String? title;
  int? score;
  List<Options>? options;
  List<OptionsA>? optionsA;
  List<OptionsB>? optionsB;

  Data({
    this.typeId,
    this.typeLabel,
    this.questionId,
    this.image,
    this.audio,
    this.mainprogramId,
    this.label,
    this.title,
    this.score,
    this.options,
    this.optionsA,
    this.optionsB,
  });

  Data.fromJson(Map<String, dynamic> json) {
    typeId = json['type_id'];
    typeLabel = json['type_label'];
    questionId = json['question_id'];
    image = json['image'];
    audio = json['audio'];
    mainprogramId = json['mainprogram_id'];
    label = json['label'];
    title = json['title'];
    score = json['score'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(Options.fromJson(v));
      });
    }
    if (json['options_a'] != null) {
      optionsA = <OptionsA>[];
      json['options_a'].forEach((v) {
        optionsA!.add(OptionsA.fromJson(v));
      });
    }
    if (json['options_b'] != null) {
      optionsB = <OptionsB>[];
      json['options_b'].forEach((v) {
        optionsB!.add(OptionsB.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type_id'] = typeId;
    data['type_label'] = typeLabel;
    data['question_id'] = questionId;
    data['image'] = image;
    data['audio'] = audio;
    data['mainprogram_id'] = mainprogramId;
    data['label'] = label;
    data['title'] = title;
    data['score'] = score;
    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    if (optionsA != null) {
      data['options_a'] = optionsA!.map((v) => v.toJson()).toList();
    }
    if (optionsB != null) {
      data['options_b'] = optionsB!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  int? optionId;
  String? titleLeft;
  List<String>? titleRight;
  int? isCorrect;
  int? order;
  String? imageLeft;

  Options({this.optionId, this.titleLeft, this.titleRight, this.isCorrect, this.order, this.imageLeft});

  Options.fromJson(Map<String, dynamic> json) {
    optionId = json['option_id'];
    titleLeft = json['title_left'];
    titleRight = json['title_right'] != null ? (json['title_right'] as List).map((e) => e.toString()).toList() : null;
    isCorrect = json['is_correct'];
    order = json['order'];
    imageLeft = json['image_left'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['option_id'] = optionId;
    data['title_left'] = titleLeft;
    data['title_right'] = titleRight;
    data['is_correct'] = isCorrect;
    data['order'] = order;
    data['image_left'] = imageLeft;
    return data;
  }
}

class OptionsA {
  String? titleLeft;
  String? imageLeft;

  OptionsA({this.titleLeft, this.imageLeft});

  OptionsA.fromJson(Map<String, dynamic> json) {
    titleLeft = json['title_left'];
    imageLeft = json['image_left'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title_left'] = titleLeft;
    data['image_left'] = imageLeft;
    return data;
  }
}

class OptionsB {
  String? titleRight;
  String? imageRight;

  OptionsB({this.titleRight, this.imageRight});

  OptionsB.fromJson(Map<String, dynamic> json) {
    titleRight = json['title_right'];
    imageRight = json['image_right'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title_right'] = titleRight;
    data['image_right'] = imageRight;
    return data;
  }
}
