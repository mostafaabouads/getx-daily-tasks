import '../../domain/entities/task.dart';

List<Task> seedTasks(DateTime now) => [
      Task(
        id: '1',
        title: 'Review email',
        description: 'Reply to client messages',
        date: DateTime(now.year, now.month, now.day, 9),
        priority: TaskPriority.medium,
        isDone: true,
      ),
      Task(
        id: '2',
        title: 'Team meeting',
        description: 'Discuss the weekly plan',
        date: DateTime(now.year, now.month, now.day, 15),
        priority: TaskPriority.medium,
      ),
      Task(
        id: '3',
        title: 'Logo design',
        description: 'Deliver the first version to the client',
        date: DateTime(now.year, now.month, now.day, 17),
        priority: TaskPriority.high,
      ),
      Task(
        id: '4',
        title: 'Client call',
        date: now.add(const Duration(days: 1)),
        priority: TaskPriority.high,
      ),
    ];
