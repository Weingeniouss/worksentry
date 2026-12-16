// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class InvitePersonController extends GetxController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final RxString selectedRole = 'Employee'.obs;
  final RxString firstNameErrorText = ''.obs;

  void sendInvite() {
    if (firstNameController.text.trim().isEmpty) {
      firstNameErrorText.value = 'First name is required';
      return;
    }

    firstNameErrorText.value = '';

    AppToast.showSuccess(
      title: 'Invite Sent',
      description: 'Workspace invitation sent successfully!',
    );

    Get.back();
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    super.onClose();
  }
}
