class TodoListModel {
  int? code;
  String? message;
  List<DataTodoList>? data;

  TodoListModel({this.code, this.message, this.data});

  TodoListModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DataTodoList>[];
      json['data'].forEach((v) {
        data!.add(DataTodoList.fromJson(v));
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

class DataTodoList {
  String? date;
  List<Tasks>? tasks;

  DataTodoList({this.date, this.tasks});

  DataTodoList.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    if (json['tasks'] != null) {
      tasks = <Tasks>[];
      json['tasks'].forEach((v) {
        tasks!.add(Tasks.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    if (tasks != null) {
      data['tasks'] = tasks!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Tasks {
  int? id;
  String? category;
  int? categoryId;
  String? color;
  String? title;
  String? date;
  String? time;
  int? status;
  int? alert;
  String? description;

  Tasks({this.id, this.category, this.categoryId, this.color, this.title, this.date, this.time, this.status, this.alert, this.description});

  Tasks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    category = json['category'];
    categoryId = json['category_id'];
    color = json['color'];
    title = json['title'];
    date = json['date'];
    time = json['time'];
    status = json['status'];
    alert = json['alert'];
    description = json['description'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['category'] = category;
    data['category_id'] = categoryId;
    data['color'] = color;
    data['title'] = title;
    data['date'] = date;
    data['time'] = time;
    data['status'] = status;
    data['alert'] = alert;
    data['description'] = description;
    return data;
  }
}
