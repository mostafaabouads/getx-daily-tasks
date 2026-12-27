import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/settings/settings_controller.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/arabic_date.dart';
import '../../../../core/utils/english_date.dart';
import '../../../../core/widgets/app_chrome.dart';
import 'add_task_view.dart';
import 'all_tasks_view.dart';
import 'bindings/add_task_binding.dart';
import 'bindings/all_tasks_binding.dart';
import 'controllers/today_controller.dart';
import 'settings/settings_view.dart';
import 'widgets/app_drawer.dart';
import 'widgets/task_tile.dart';

class TodayView extends GetView<TodayController> {
  const TodayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      drawer: const AppDrawer(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.navyDark,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: () async {
          final added = await Get.to<bool>(
            () => const AddTaskView(),
            binding: AddTaskBinding(),
          );
          if (added ?? false) controller.load();
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add, size: 20),
            Text('add'.tr, style: const TextStyle(fontSize: 9)),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 8,
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home, color: AppTheme.navy),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.calendar_month_outlined,
                  color: Colors.grey,
                ),
                onPressed: () => Get.off(
                  () => const AllTasksView(),
                  binding: AllTasksBinding(),
                ),
              ),
              const SizedBox(width: 48),
              IconButton(
                icon: const Icon(
                  Icons.check_circle_outline,
                  color: Colors.grey,
                ),
                onPressed: () => Get.off(
                  () => const AllTasksView(),
                  binding: AllTasksBinding(),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.settings_outlined,
                    color: Colors.grey),
                onPressed: () => Get.to(() => const SettingsView()),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Builder(
            builder: (context) => NavyHeader(
              title: 'today'.tr,
              subtitle: 'Today',
              leading: IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
              bottom: DatePill(
                text: Get.find<SettingsController>()
                            .locale
                            .value
                            .languageCode ==
                        'ar'
                    ? arabicDate(DateTime.now())
                    : englishDate(DateTime.now()),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.tasks.isEmpty) {
                return Center(child: Text('empty_today'.tr));
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                itemCount: controller.tasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) {
                  final task = controller.tasks[i];
                  return TaskTile(
                    task: task,
                    onTap: () => controller.toggle(task),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
