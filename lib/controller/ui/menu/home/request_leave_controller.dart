// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/model/home/leave_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class RequestLeaveController extends GetxController {
  final TextEditingController noteController = TextEditingController();

  final RxString selectedMember = 'Choose a member'.obs;
  final RxString selectedLeaveType = 'Choose a leave type'.obs;
  final RxInt durationOption = 0.obs; // 0 = Full day, 1 = 1st half, 2 = 2nd half
  final RxString fromDate = 'Dec 30, 2026'.obs;
  final RxString toDate = 'Dec 30, 2026'.obs;
  final RxString daysCountText = '1 day'.obs;

  final List<String> memberOptions = [
    'Pratham Desai',
    'Fiyusha Jain',
    'Yogesh Beldar',
    'Nilesh Paradva',
    'Surbhi Soni',
  ];

  final List<String> leaveTypeOptions = [
    'Casual Leave',
    'Sick Leave',
    'Annual Leave',
    'Other',
  ];

  void selectMember(String val) {
    selectedMember.value = val;
  }

  void selectLeaveType(String val) {
    selectedLeaveType.value = val;
  }

  void selectDuration(int index) {
    durationOption.value = index;
  }

  Future<void> pickFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 12, 30),
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      fromDate.value =
          '${_monthAbbr(picked.month)} ${picked.day.toString().padLeft(2, '0')}, ${picked.year}';
    }
  }

  Future<void> pickToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 12, 30),
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      toDate.value =
          '${_monthAbbr(picked.month)} ${picked.day.toString().padLeft(2, '0')}, ${picked.year}';
    }
  }

  String _monthAbbr(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }

  void submitRequest() {
    if (selectedMember.value == 'Choose a member') {
      AppToast.showError(
        title: 'Select Member',
        description: 'Please select a member for the leave request.',
      );
      return;
    }

    if (selectedLeaveType.value == 'Choose a leave type') {
      AppToast.showError(
        title: 'Select Leave Type',
        description: 'Please select a leave type.',
      );
      return;
    }

    final String noteText = noteController.text.trim();
    if (noteText.isEmpty) {
      AppToast.showError(
        title: 'Enter Note',
        description: 'Please enter a note explaining why you applied for leave.',
      );
      return;
    }

    // Add new pending leave request to LeaveController
    if (Get.isRegistered<LeaveController>()) {
      final leaveCtrl = Get.find<LeaveController>();
      final String durationText = durationOption.value == 0
          ? 'Full day'
          : (durationOption.value == 1 ? '1st half' : '2nd half');

      leaveCtrl.pendingLeavesList.insert(
        0,
        PendingLeaveModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          memberName: selectedMember.value,
          leaveType: selectedLeaveType.value,
          dates: fromDate.value == toDate.value
              ? fromDate.value
              : '${fromDate.value} – ${toDate.value}',
          days: '1',
          duration: durationText,
          reasonToApply: noteText,
        ),
      );
    }

    AppToast.showSuccess(
      title: 'Leave Requested',
      description: 'Your leave request has been submitted for approval.',
    );
    Get.back();
  }

  @override
  void onClose() {
    noteController.dispose();
    super.onClose();
  }
}
