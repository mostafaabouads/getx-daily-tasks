import 'package:get/get.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import 'today_controller.dart';

class AllTasksController extends GetxController {
  AllTasksController(this._getAllTasks, this._deleteTask);

  final GetAllTasks _getAllTasks;
  final DeleteTask _deleteTask;

  final tasks = <Task>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    tasks.assignAll(await _getAllTasks());
    isLoading.value = false;
  }

  Future<void> remove(Task task) async {
    await _deleteTask(task.id);
    tasks.removeWhere((t) => t.id == task.id);
    if (Get.isRegistered<TodayController>()) {
      Get.find<TodayController>().load();
    }
  }
}
