// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AddPersonController extends GetxController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  final RxString firstNameErrorText = ''.obs;

  void addPerson() {
    if (firstNameController.text.trim().isEmpty) {
      firstNameErrorText.value = 'First name is required';
      return;
    }

    firstNameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Person Added',
      description: '${firstNameController.text} has been added successfully!',
    );

    Get.back();
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
