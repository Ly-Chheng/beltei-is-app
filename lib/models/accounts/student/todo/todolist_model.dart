class TodoListModel {
  int? code;
  String? message;
  List<Data>? data;
  int? total;

  TodoListModel({this.code, this.message, this.data, this.total});

  TodoListModel.fromJson(Map<String, dynamic> json) {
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
  String? date;
  List<Tasks>? tasks;

  Data({this.date, this.tasks});

  Data.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? task;
  String? description;
  String? label;
  String? priority;
  String? time;
  String? date;

  Tasks({this.id, this.task, this.description, this.label, this.priority, this.time, this.date});

  Tasks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    task = json['task'];
    description = json['description'];
    label = json['label'];
    priority = json['priority'];
    time = json['time'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['task'] = task;
    data['description'] = description;
    data['label'] = label;
    data['priority'] = priority;
    data['time'] = time;
    data['date'] = date;
    return data;
  }
}
