// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AddBreakController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();

  final RxBool isPaid = true.obs;
  final RxString nameErrorText = ''.obs;
  final RxString durationText = '—'.obs;

  void toggleType(bool paidValue) {
    isPaid.value = paidValue;
  }

  void addBreak() {
    if (nameController.text.trim().isEmpty) {
      nameErrorText.value = 'Enter a break name';
      return;
    }

    nameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Break Added',
      description: '${nameController.text} has been created successfully!',
    );

    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    super.onClose();
  }
}
