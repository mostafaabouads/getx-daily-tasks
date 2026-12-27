import 'package:flutter_test/flutter_test.dart';

import 'package:demo/features/tasks/domain/entities/task.dart';
import 'package:demo/features/tasks/domain/repositories/task_repository.dart';
import 'package:demo/features/tasks/domain/usecases/get_today_tasks.dart';

class FakeTaskRepository implements TaskRepository {
  FakeTaskRepository(this.tasks);

  final List<Task> tasks;

  @override
  Future<List<Task>> getTasks() async => tasks;

  @override
  Future<void> addTask(Task task) async => tasks.add(task);

  @override
  Future<void> updateTask(Task task) async {}

  @override
  Future<void> deleteTask(String id) async {}
}

void main() {
  test('returns only today tasks, high priority first', () async {
    final now = DateTime(2026, 12, 8, 10);
    final repository = FakeTaskRepository([
      Task(id: '1', title: 'low today', date: now, priority: TaskPriority.low),
      Task(id: '2', title: 'high today', date: now, priority: TaskPriority.high),
      Task(
        id: '3',
        title: 'high tomorrow',
        date: now.add(const Duration(days: 1)),
        priority: TaskPriority.high,
      ),
    ]);

    final result = await GetTodayTasks(repository)(now);

    expect(result.map((t) => t.id), ['2', '1']);
  });
}
