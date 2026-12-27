import 'package:get_storage/get_storage.dart';

import '../models/task_model.dart';
import 'seed_tasks.dart';

class TaskLocalDataSource {
  TaskLocalDataSource(this._box);

  final GetStorage _box;

  static const _key = 'tasks';

  List<TaskModel> readAll() {
    final raw = _box.read<List>(_key);
    if (raw == null) {
      final seeded =
          seedTasks(DateTime.now()).map(TaskModel.fromEntity).toList();
      writeAll(seeded);
      return seeded;
    }
    return raw
        .map((e) => TaskModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> writeAll(List<TaskModel> tasks) =>
      _box.write(_key, tasks.map((t) => t.toJson()).toList());
}
