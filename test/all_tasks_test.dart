import 'package:flutter_test/flutter_test.dart';

import 'package:demo/features/tasks/domain/entities/task.dart';
import 'package:demo/features/tasks/domain/repositories/task_repository.dart';
import 'package:demo/features/tasks/domain/usecases/delete_task.dart';
import 'package:demo/features/tasks/domain/usecases/get_all_tasks.dart';

class FakeRepository implements TaskRepository {
  FakeRepository(this.tasks);

  final List<Task> tasks;
  String? deletedId;

  @override
  Future<List<Task>> getTasks() async => tasks;

  @override
  Future<void> addTask(Task task) async {}

  @override
  Future<void> updateTask(Task task) async {}

  @override
  Future<void> deleteTask(String id) async => deletedId = id;
}

void main() {
  test('deleting passes the task id to the repository', () async {
    final repository = FakeRepository([]);

    await DeleteTask(repository)('42');

    expect(repository.deletedId, '42');
  });

  test('all tasks come sorted by date', () async {
    final today = DateTime(2026, 12, 9);
    final repository = FakeRepository([
      Task(
          id: '2',
          title: 'Tomorrow',
          date: today.add(const Duration(days: 1))),
      Task(id: '1', title: 'Today', date: today),
    ]);

    final result = await GetAllTasks(repository)();

    expect(result.first.id, '1');
  });
}
