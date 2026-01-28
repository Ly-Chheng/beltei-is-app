class TodoCategoryModel {
  int? code;
  String? message;
  List<DataTodoCategory>? data;

  TodoCategoryModel({this.code, this.message, this.data});

  TodoCategoryModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DataTodoCategory>[];
      json['data'].forEach((v) {
        data!.add(DataTodoCategory.fromJson(v));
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

class DataTodoCategory {
  int? id;
  String? name;
  String? color;
  int? total;
  int? completed;
  double? progress;

  DataTodoCategory({this.id, this.name, this.color, this.total, this.completed, this.progress});

  DataTodoCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    color = json['color'];
    total = json['total'];
    completed = json['completed'];
    progress = (json['progress'] is int) ? (json['progress'] as int).toDouble() : (json['progress'] as double?);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['color'] = color;
    data['total'] = total;
    data['completed'] = completed;
    data['progress'] = progress;
    return data;
  }
}
