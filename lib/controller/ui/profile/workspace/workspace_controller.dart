// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class WorkspaceController extends GetxController {
  final RxBool employeesCanEditTasks = true.obs;
  final RxBool autoApproveManualTime = false.obs;
  final RxBool projectManagersCanEditManualTime = false.obs;
  final RxBool addBreakTimeToBillableHours = false.obs;
  final RxBool estimatedTimeRequiredOnEveryTask = true.obs;

  final Rx<RangeValues> activityRange = const RangeValues(0, 100).obs;
  final String timeZoneText = 'Asia/Calcutta +05:30';

  void toggleEmployeesCanEditTasks(bool value) {
    employeesCanEditTasks.value = value;
    AppToast.showInfo(
      title: 'Permissions',
      description: value ? 'Employees can edit tasks' : 'Employees task editing disabled',
    );
  }

  void toggleAutoApproveManualTime(bool value) {
    autoApproveManualTime.value = value;
    AppToast.showInfo(
      title: 'Permissions',
      description: value ? 'Auto-approve manual time enabled' : 'Auto-approve manual time disabled',
    );
  }

  void toggleProjectManagersCanEditManualTime(bool value) {
    projectManagersCanEditManualTime.value = value;
    AppToast.showInfo(
      title: 'Permissions',
      description: value ? 'Project managers can edit manual time' : 'Project managers manual time editing disabled',
    );
  }

  void toggleAddBreakTimeToBillableHours(bool value) {
    addBreakTimeToBillableHours.value = value;
    AppToast.showInfo(
      title: 'Permissions',
      description: value ? 'Break time added to billable hours' : 'Break time billable hours disabled',
    );
  }

  void toggleEstimatedTimeRequiredOnEveryTask(bool value) {
    estimatedTimeRequiredOnEveryTask.value = value;
    AppToast.showInfo(
      title: 'Permissions',
      description: value ? 'Estimated time required on every task' : 'Estimated time required disabled',
    );
  }

  void updateActivityRange(RangeValues newRange) {
    activityRange.value = newRange;
  }
}
