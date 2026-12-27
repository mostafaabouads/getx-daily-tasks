import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../data/datasources/task_local_data_source.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../controllers/all_tasks_controller.dart';

class AllTasksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TaskLocalDataSource(GetStorage()));
    Get.lazyPut<TaskRepository>(
      () => TaskRepositoryImpl(Get.find<TaskLocalDataSource>()),
    );
    Get.lazyPut(() => GetAllTasks(Get.find<TaskRepository>()));
    Get.lazyPut(() => DeleteTask(Get.find<TaskRepository>()));
    Get.lazyPut(
      () => AllTasksController(
        Get.find<GetAllTasks>(),
        Get.find<DeleteTask>(),
      ),
      fenix: true,
    );
  }
}
