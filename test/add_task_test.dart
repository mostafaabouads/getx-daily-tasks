import 'package:flutter_test/flutter_test.dart';

import 'package:demo/features/tasks/domain/entities/task.dart';
import 'package:demo/features/tasks/domain/repositories/task_repository.dart';
import 'package:demo/features/tasks/domain/usecases/add_task.dart';

class SpyRepository implements TaskRepository {
  Task? added;

  @override
  Future<List<Task>> getTasks() async => [];

  @override
  Future<void> addTask(Task task) async => added = task;

  @override
  Future<void> updateTask(Task task) async {}

  @override
  Future<void> deleteTask(String id) async {}
}

void main() {
  test('adding a task stores it through the repository', () async {
    final repository = SpyRepository();
    final task = Task(
      id: '9',
      title: 'New task',
      date: DateTime(2026, 12, 9),
      priority: TaskPriority.low,
    );

    await AddTask(repository)(task);

    expect(repository.added?.id, '9');
    expect(repository.added?.priority, TaskPriority.low);
  });
}
