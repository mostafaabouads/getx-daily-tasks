import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTodayTasks {
  const GetTodayTasks(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> call(DateTime today) async {
    final all = await _repository.getTasks();
    final result = all.where((t) => _sameDay(t.date, today)).toList()
      ..sort((a, b) => a.priority.index.compareTo(b.priority.index));
    return result;
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
