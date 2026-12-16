// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class CreateTicketController extends GetxController {
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final RxString selectedType = ''.obs;
  final RxString selectedOS = ''.obs;
  final RxString subjectErrorText = ''.obs;

  void createTicket() {
    if (subjectController.text.trim().isEmpty) {
      subjectErrorText.value = 'Enter a subject';
      return;
    }

    subjectErrorText.value = '';

    AppToast.showSuccess(
      title: 'Ticket Created',
      description:
          'Support ticket submitted successfully. Our team will contact you.',
    );

    Get.back();
  }

  void onAddAttachments() {
    AppToast.showInfo(
      title: 'Add Attachments',
      description: 'Opening file picker...',
    );
  }

  @override
  void onClose() {
    subjectController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
