import 'package:flutter_test/flutter_test.dart';

import 'package:demo/features/tasks/data/models/task_model.dart';
import 'package:demo/features/tasks/domain/entities/task.dart';
import 'package:demo/features/tasks/domain/repositories/task_repository.dart';
import 'package:demo/features/tasks/domain/usecases/toggle_task_done.dart';

class SpyRepository implements TaskRepository {
  Task? updated;

  @override
  Future<List<Task>> getTasks() async => [];

  @override
  Future<void> addTask(Task task) async {}

  @override
  Future<void> updateTask(Task task) async => updated = task;

  @override
  Future<void> deleteTask(String id) async {}
}

void main() {
  test('a task model survives a JSON round trip', () {
    final model = TaskModel(
      id: '7',
      title: 'Write tests',
      description: 'Data layer',
      date: DateTime(2026, 12, 8, 9, 30),
      priority: TaskPriority.high,
      isDone: true,
    );

    final copy = TaskModel.fromJson(model.toJson());

    expect(copy.id, '7');
    expect(copy.title, 'Write tests');
    expect(copy.description, 'Data layer');
    expect(copy.date, DateTime(2026, 12, 8, 9, 30));
    expect(copy.priority, TaskPriority.high);
    expect(copy.isDone, true);
  });

  test('toggling flips the done flag', () async {
    final repository = SpyRepository();
    final task = Task(id: '1', title: 'Task', date: DateTime(2026, 12, 8));

    await ToggleTaskDone(repository)(task);

    expect(repository.updated?.isDone, true);
  });
}
