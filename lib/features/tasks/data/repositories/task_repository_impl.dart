import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(this._source);

  final TaskLocalDataSource _source;

  @override
  Future<List<Task>> getTasks() async => _source.readAll();

  @override
  Future<void> addTask(Task task) async {
    final all = _source.readAll()..add(TaskModel.fromEntity(task));
    await _source.writeAll(all);
  }

  @override
  Future<void> updateTask(Task task) async {
    final all = _source.readAll();
    final index = all.indexWhere((t) => t.id == task.id);
    if (index == -1) return;
    all[index] = TaskModel.fromEntity(task);
    await _source.writeAll(all);
  }

  @override
  Future<void> deleteTask(String id) async {
    final all = _source.readAll()..removeWhere((t) => t.id == id);
    await _source.writeAll(all);
  }
}
