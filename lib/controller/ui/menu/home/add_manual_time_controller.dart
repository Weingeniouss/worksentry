// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AddManualTimeController extends GetxController {
  final RxString selectedProject = ''.obs;
  final RxString selectedTask = ''.obs;
  final RxString selectedDate = 'December 4th, 2026'.obs;

  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController workDescriptionController = TextEditingController();

  final RxString durationText = '—'.obs;

  void saveManualTime() {
    if (selectedProject.value.isEmpty) {
      AppToast.showError(
        title: 'Project Required',
        description: 'Please choose a project.',
      );
      return;
    }

    if (workDescriptionController.text.trim().length < 15) {
      AppToast.showError(
        title: 'Description Required',
        description:
            'Please enter at least 15 characters describing what you worked on.',
      );
      return;
    }

    AppToast.showSuccess(
      title: 'Manual Time Saved',
      description: 'Manual time request submitted for approval.',
    );

    Get.back();
  }

  @override
  void onClose() {
    startTimeController.dispose();
    endTimeController.dispose();
    workDescriptionController.dispose();
    super.onClose();
  }
}
