// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AddHolidayController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  final RxBool isHolidayType = true.obs;
  final RxBool isWholeWorkspace = true.obs;
  final RxBool isNonWorkingDay = true.obs;
  final RxString selectedDateRange = ''.obs;
  final RxString nameErrorText = ''.obs;

  void toggleType(bool holidayValue) {
    isHolidayType.value = holidayValue;
  }

  void toggleAppliesTo(bool workspaceValue) {
    isWholeWorkspace.value = workspaceValue;
  }

  void toggleNonWorkingDay(bool? val) {
    isNonWorkingDay.value = val ?? false;
  }

  void addHoliday() {
    if (nameController.text.trim().isEmpty) {
      nameErrorText.value = 'Enter a name';
      return;
    }

    nameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Holiday Added',
      description: '${nameController.text} has been created successfully!',
    );

    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    messageController.dispose();
    super.onClose();
  }
}
