import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ToggleTaskDone {
  const ToggleTaskDone(this._repository);

  final TaskRepository _repository;

  Future<void> call(Task task) =>
      _repository.updateTask(task.copyWith(isDone: !task.isDone));
}
