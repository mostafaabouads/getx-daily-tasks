import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';

class AddTaskController extends GetxController {
  AddTaskController(this._addTask);

  final AddTask _addTask;

  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final date = DateTime.now().obs;
  final priority = TaskPriority.medium.obs;
  final isSaving = false.obs;

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: Get.context!,
      initialDate: date.value,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) date.value = picked;
  }

  Future<void> save() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    isSaving.value = true;
    await _addTask(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      date: date.value,
      priority: priority.value,
    ));
    isSaving.value = false;
    Get.back(result: true);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
