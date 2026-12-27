import '../entities/task.dart';
import '../repositories/task_repository.dart';

class AddTask {
  const AddTask(this._repository);

  final TaskRepository _repository;

  Future<void> call(Task task) => _repository.addTask(task);
}
