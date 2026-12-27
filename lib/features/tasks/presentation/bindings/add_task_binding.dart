import 'package:get/get.dart';

import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/add_task.dart';
import '../controllers/add_task_controller.dart';

class AddTaskBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddTask(Get.find<TaskRepository>()));
    Get.lazyPut(() => AddTaskController(Get.find<AddTask>()));
  }
}
