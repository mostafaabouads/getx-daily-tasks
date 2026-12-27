import 'package:get/get.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/get_today_tasks.dart';
import '../../domain/usecases/toggle_task_done.dart';

class TodayController extends GetxController {
  TodayController(this._getTodayTasks, this._toggleTaskDone);

  final GetTodayTasks _getTodayTasks;
  final ToggleTaskDone _toggleTaskDone;

  final tasks = <Task>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> toggle(Task task) async {
    await _toggleTaskDone(task);
    tasks.assignAll(await _getTodayTasks(DateTime.now()));
  }

  Future<void> load() async {
    isLoading.value = true;
    tasks.assignAll(await _getTodayTasks(DateTime.now()));
    isLoading.value = false;
  }
}
