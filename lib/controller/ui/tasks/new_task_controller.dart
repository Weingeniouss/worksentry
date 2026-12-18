// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class NewTaskController extends GetxController {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();
  final TextEditingController minsController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();

  final RxString selectedProject = ''.obs;
  final RxString selectedTaskList = ''.obs;
  final RxString selectedType = AppString.newDevelopmentType.obs;
  final RxString selectedStatus = AppString.openStatus.obs;
  final RxString selectedPriority = AppString.nonePriority.obs;
  final RxString selectedAssignees = ''.obs;
  final RxString selectedStartDate = ''.obs;
  final RxString selectedDueDate = ''.obs;

  final RxString taskNameErrorText = ''.obs;

  void saveTask() {
    if (taskNameController.text.trim().isEmpty) {
      taskNameErrorText.value = AppString.enterTaskNameError;
      return;
    }

    taskNameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Task Created',
      description: '${taskNameController.text} created successfully!',
    );

    Get.back();
  }

  void onAddAttachments() {
    AppToast.showInfo(
      title: 'Add Attachments',
      description: 'Opening file picker for task attachments...',
    );
  }

  void onAddTag() {
    AppToast.showInfo(
      title: 'Add Tag',
      description: 'Opening tag selector...',
    );
  }

  @override
  void onClose() {
    taskNameController.dispose();
    descriptionController.dispose();
    hoursController.dispose();
    minsController.dispose();
    tagsController.dispose();
    super.onClose();
  }
}
