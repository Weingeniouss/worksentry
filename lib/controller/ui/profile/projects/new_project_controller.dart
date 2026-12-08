// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class NewProjectController extends GetxController {
  // Basics Controllers
  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController clientNameController = TextEditingController();
  final TextEditingController techStackController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  // Dropdown States
  final RxString selectedType = ''.obs;
  final RxString selectedCategory = ''.obs;
  final RxString selectedStatus = 'Active'.obs;
  final RxString selectedManager = ''.obs;
  final RxString selectedScreenshotMode = 'Background'.obs;

  // Timeline Date States
  final RxString startDate = ''.obs;
  final RxString internalCompletionDate = ''.obs;
  final RxString deliveryDate = ''.obs;

  // Billing & Budget States
  final RxString selectedBillingType = ''.obs;
  final RxString selectedCostModel = ''.obs;
  final RxString selectedCurrency = 'INR'.obs;
  final TextEditingController budgetThresholdController =
      TextEditingController(text: '80 %');
  final RxBool stopWorkOnAlertThreshold = false.obs;
  final RxBool preventWorkOverBudget = false.obs;

  // Team Member Section Controllers
  final RxString selectedMember = ''.obs;
  final TextEditingController billingRateController = TextEditingController();
  final TextEditingController estHoursController = TextEditingController();
  final TextEditingController weeklyLimitController =
      TextEditingController(text: '40');
  final TextEditingController internalCostController = TextEditingController();

  void toggleStopWorkOnAlert(bool? val) {
    if (val != null) stopWorkOnAlertThreshold.value = val;
  }

  void togglePreventWorkOverBudget(bool? val) {
    if (val != null) preventWorkOverBudget.value = val;
  }

  void createProject() {
    if (projectNameController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'Project Name Required',
        description: 'Please enter a name for the project.',
      );
      return;
    }

    if (clientNameController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'Client Name Required',
        description: 'Please enter client name.',
      );
      return;
    }

    AppToast.showSuccess(
      title: 'Project Created',
      description:
          '${projectNameController.text} has been created successfully!',
    );

    Get.back();
  }

  void onChooseFiles() {
    AppToast.showInfo(
      title: 'Upload Files',
      description: 'Opening file picker...',
    );
  }

  void onAddTeamMember() {
    AppToast.showInfo(
      title: 'Team Member',
      description: 'Added team member slot to project.',
    );
  }

  @override
  void onClose() {
    projectNameController.dispose();
    clientNameController.dispose();
    techStackController.dispose();
    descriptionController.dispose();
    budgetThresholdController.dispose();
    billingRateController.dispose();
    estHoursController.dispose();
    weeklyLimitController.dispose();
    internalCostController.dispose();
    super.onClose();
  }
}
