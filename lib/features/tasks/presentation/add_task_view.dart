import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_chrome.dart';
import '../domain/entities/task.dart';
import 'controllers/add_task_controller.dart';

class AddTaskView extends GetView<AddTaskController> {
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          NavyHeader(
            title: 'add_task'.tr,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: Get.back,
            ),
          ),
          Expanded(
            child: Form(
              key: controller.formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _FieldLabel('title_label'.tr),
                  const SizedBox(height: 8),
                  _WhiteField(
                    child: TextFormField(
                      controller: controller.titleController,
                      decoration: InputDecoration(
                        hintText: 'task_title'.tr,
                        border: InputBorder.none,
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'title_required'.tr
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _FieldLabel('task_description'.tr),
                  const SizedBox(height: 8),
                  _WhiteField(
                    child: TextFormField(
                      controller: controller.descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _FieldLabel('due_date'.tr),
                  const SizedBox(height: 8),
                  Obx(
                    () => _WhiteField(
                      child: InkWell(
                        onTap: controller.pickDate,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                color: AppTheme.navy,
                                size: 18,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  '${controller.date.value.day}/${controller.date.value.month}/${controller.date.value.year}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: AppTheme.navy,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.chevron_left,
                                color: AppTheme.navy,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _FieldLabel('priority'.tr),
                  const SizedBox(height: 8),
                  Obx(
                    () => Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        children: [
                          _PriorityChip(
                            label: 'Low',
                            color: AppTheme.navy,
                            selected:
                                controller.priority.value == TaskPriority.low,
                            onTap: () => controller.priority.value =
                                TaskPriority.low,
                          ),
                          const SizedBox(width: 12),
                          _PriorityChip(
                            label: 'Med',
                            color: AppTheme.amber,
                            selected: controller.priority.value ==
                                TaskPriority.medium,
                            onTap: () => controller.priority.value =
                                TaskPriority.medium,
                          ),
                          const SizedBox(width: 12),
                          _PriorityChip(
                            label: 'High',
                            color: AppTheme.accentRed,
                            selected:
                                controller.priority.value == TaskPriority.high,
                            onTap: () => controller.priority.value =
                                TaskPriority.high,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: Obx(
                      () => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.navyDark,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: controller.isSaving.value
                            ? null
                            : controller.save,
                        child: Text(
                          'save'.tr,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: AppTheme.ink,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _WhiteField extends StatelessWidget {
  const _WhiteField({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}

class _PriorityChip extends StatelessWidget {
  const _PriorityChip({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? color : color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
