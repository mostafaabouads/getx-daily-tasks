import 'package:get/get.dart';

import 'package:get_storage/get_storage.dart';

import '../../data/datasources/task_local_data_source.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/get_today_tasks.dart';
import '../../domain/usecases/toggle_task_done.dart';
import '../controllers/today_controller.dart';

class TodayBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TaskLocalDataSource(GetStorage()));
    Get.lazyPut<TaskRepository>(
      () => TaskRepositoryImpl(Get.find<TaskLocalDataSource>()),
    );
    Get.lazyPut(() => GetTodayTasks(Get.find<TaskRepository>()));
    Get.lazyPut(() => ToggleTaskDone(Get.find<TaskRepository>()));
    Get.lazyPut(
      () => TodayController(
        Get.find<GetTodayTasks>(),
        Get.find<ToggleTaskDone>(),
      ),
      fenix: true,
    );
  }
}
