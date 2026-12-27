import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetAllTasks {
  const GetAllTasks(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> call() async {
    final result = await _repository.getTasks();
    result.sort((a, b) {
      final byDate = a.date.compareTo(b.date);
      if (byDate != 0) return byDate;
      return a.priority.index.compareTo(b.priority.index);
    });
    return result;
  }
}
