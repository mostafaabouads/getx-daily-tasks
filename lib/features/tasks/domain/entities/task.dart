enum TaskPriority { high, medium, low }

class Task {
  const Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.date,
    this.priority = TaskPriority.medium,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String description;
  final DateTime date;
  final TaskPriority priority;
  final bool isDone;

  Task copyWith({bool? isDone}) => Task(
        id: id,
        title: title,
        description: description,
        date: date,
        priority: priority,
        isDone: isDone ?? this.isDone,
      );
}
