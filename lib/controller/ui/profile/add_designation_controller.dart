// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AddDesignationController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final RxString nameErrorText = ''.obs;

  void addDesignation() {
    if (nameController.text.trim().isEmpty) {
      nameErrorText.value = 'Enter a designation name';
      return;
    }

    nameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Designation Added',
      description: '${nameController.text} has been created successfully!',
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
