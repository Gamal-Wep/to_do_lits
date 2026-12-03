class TaskModel {
  int id;
  String title;
  String description;
  bool isCompleted;
  String createdAt;

  TaskModel({
    required this.createdAt,
    required this.description,
    required this.id,
    required this.isCompleted,
    required this.title,
  });
}

class Tasks {
  List? todoList;
  String message;
  bool statuse;
  Tasks({required this.message, required this.statuse, required this.todoList});
  factory Tasks.fromJson(Map json) {
    return Tasks(
      message: json['message'],
      statuse: json['statuse'],
      todoList: json['todoList'].Map<TaskModel>(
        (task) => TaskModel(
          createdAt: task['createdAt'],
          description: task['description'],
          id: json['id'],
          isCompleted: json['isCompleted'],
          title: json['title'],
        ),
      ),
    );
  }
}
