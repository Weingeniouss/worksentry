// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/home/leave_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class LeaveController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedSegmentIndex = 0.obs; // 0 = Pending, 1 = Approved, 2 = Rejected
  final RxList<WorkedDayOffModel> workedDaysOffList = <WorkedDayOffModel>[].obs;
  final RxList<ApprovedLeaveModel> approvedLeavesList = <ApprovedLeaveModel>[].obs;
  final RxList<RejectedLeaveModel> rejectedLeavesList = <RejectedLeaveModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> statusTabs = ['Pending', 'Approved', 'Rejected'];

  @override
  void onInit() {
    super.onInit();
    workedDaysOffList.assignAll(WorkedDayOffModel.getMockWorkedDaysOff());
    approvedLeavesList.assignAll(ApprovedLeaveModel.getMockApprovedLeaves());
    rejectedLeavesList.assignAll(RejectedLeaveModel.getMockRejectedLeaves());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<WorkedDayOffModel> get filteredWorkedDaysOff {
    if (searchQuery.value.isEmpty) {
      return workedDaysOffList;
    }
    return workedDaysOffList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  List<ApprovedLeaveModel> get filteredApprovedLeaves {
    if (searchQuery.value.isEmpty) {
      return approvedLeavesList;
    }
    return approvedLeavesList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.leaveType.toLowerCase().contains(searchQuery.value) ||
          item.note.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  List<RejectedLeaveModel> get filteredRejectedLeaves {
    if (searchQuery.value.isEmpty) {
      return rejectedLeavesList;
    }
    return rejectedLeavesList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.leaveType.toLowerCase().contains(searchQuery.value) ||
          item.note.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void selectSegment(int index) {
    selectedSegmentIndex.value = index;
  }

  void onRequestLeave() {
    AppToast.showSuccess(
      title: 'Request Leave',
      description: 'Opening leave request application form...',
    );
  }

  void onApproveRequest(WorkedDayOffModel item) {
    AppToast.showSuccess(
      title: 'Approved',
      description: 'Worked day off approved for ${item.memberName}.',
    );
  }

  void onRejectRequest(WorkedDayOffModel item) {
    AppToast.showInfo(
      title: 'Rejected',
      description: 'Worked day off request rejected for ${item.memberName}.',
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening leave filter settings...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export Leaves',
      description: 'Exporting leave reports...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
