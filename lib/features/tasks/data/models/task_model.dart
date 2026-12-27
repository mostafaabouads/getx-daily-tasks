import '../../domain/entities/task.dart';

class TaskModel extends Task {
  const TaskModel({
    required super.id,
    required super.title,
    super.description = '',
    required super.date,
    super.priority = TaskPriority.medium,
    super.isDone = false,
  });

  factory TaskModel.fromEntity(Task task) => TaskModel(
        id: task.id,
        title: task.title,
        description: task.description,
        date: task.date,
        priority: task.priority,
        isDone: task.isDone,
      );

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        date: DateTime.parse(json['date'] as String),
        priority: TaskPriority.values.byName(json['priority'] as String),
        isDone: json['isDone'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'date': date.toIso8601String(),
        'priority': priority.name,
        'isDone': isDone,
      };
}
