// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class NewTaskListController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final RxString selectedProject = ''.obs;
  final RxString nameErrorText = ''.obs;

  void createList() {
    if (nameController.text.trim().isEmpty) {
      nameErrorText.value = AppString.taskListNameError;
      return;
    }

    nameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Task List Created',
      description: '${nameController.text} list created successfully!',
    );

    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
