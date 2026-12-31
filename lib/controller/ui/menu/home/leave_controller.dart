// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/home/leave_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class LeaveController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  // Top Nav Tab (0 = Leave, 1 = Overtime, 2 = Worked days off)
  final RxInt topTabNavIndex = 0.obs;

  // Search & Filter state
  final RxString searchQuery = ''.obs;
  final RxString selectedMemberFilter = 'All members'.obs;
  final RxString selectedTeamFilter = 'All teams'.obs;
  final RxString selectedDateRange = 'Select date range'.obs;
  final RxBool isBoardView = false.obs;

  // Sub-Status Segment (0 = Pending, 1 = Approved, 2 = Rejected)
  final RxInt selectedSegmentIndex = 0.obs;

  // Selection & Pagination state
  final RxBool isSelectAllChecked = false.obs;
  final RxSet<String> selectedLeaveIds = <String>{}.obs;
  final RxString rowsPerPage = '25'.obs;

  // Lists
  final RxList<PendingLeaveModel> pendingLeavesList = <PendingLeaveModel>[].obs;
  final RxList<WorkedDayOffModel> workedDaysOffList = <WorkedDayOffModel>[].obs;
  final RxList<ApprovedLeaveModel> approvedLeavesList = <ApprovedLeaveModel>[].obs;
  final RxList<RejectedLeaveModel> rejectedLeavesList = <RejectedLeaveModel>[].obs;

  final List<String> statusTabs = ['Pending', 'Approved', 'Rejected'];
  final List<String> memberOptions = ['All members', 'Pratham Desai', 'Fiyusha Jain', 'Yogesh Beldar'];
  final List<String> teamOptions = ['All teams', 'Frontend', 'Backend', 'QA Team'];
  final List<String> dateRangeOptions = ['Select date range', 'Today', 'This week', 'This month', 'Custom range'];
  final List<String> rowsPerPageOptions = ['10', '25', '50', '100'];

  @override
  void onInit() {
    super.onInit();
    pendingLeavesList.assignAll(PendingLeaveModel.getMockPendingLeaves());
    workedDaysOffList.assignAll(WorkedDayOffModel.getMockWorkedDaysOff());
    approvedLeavesList.assignAll(ApprovedLeaveModel.getMockApprovedLeaves());
    rejectedLeavesList.assignAll(RejectedLeaveModel.getMockRejectedLeaves());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<PendingLeaveModel> get filteredPendingLeaves {
    return pendingLeavesList.where((item) {
      final matchesQuery = searchQuery.value.isEmpty ||
          item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.leaveType.toLowerCase().contains(searchQuery.value) ||
          item.reasonToApply.toLowerCase().contains(searchQuery.value);
      final matchesMember = selectedMemberFilter.value == 'All members' ||
          item.memberName == selectedMemberFilter.value;
      return matchesQuery && matchesMember;
    }).toList();
  }

  List<WorkedDayOffModel> get filteredWorkedDaysOff {
    return workedDaysOffList.where((item) {
      final matchesQuery = searchQuery.value.isEmpty ||
          item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.reasonToApply.toLowerCase().contains(searchQuery.value);
      final matchesMember = selectedMemberFilter.value == 'All members' ||
          item.memberName == selectedMemberFilter.value;
      return matchesQuery && matchesMember;
    }).toList();
  }

  List<ApprovedLeaveModel> get filteredApprovedLeaves {
    return approvedLeavesList.where((item) {
      final matchesQuery = searchQuery.value.isEmpty ||
          item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.leaveType.toLowerCase().contains(searchQuery.value) ||
          item.note.toLowerCase().contains(searchQuery.value) ||
          item.reasonToApply.toLowerCase().contains(searchQuery.value);
      final matchesMember = selectedMemberFilter.value == 'All members' ||
          item.memberName == selectedMemberFilter.value;
      return matchesQuery && matchesMember;
    }).toList();
  }

  List<RejectedLeaveModel> get filteredRejectedLeaves {
    return rejectedLeavesList.where((item) {
      final matchesQuery = searchQuery.value.isEmpty ||
          item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.leaveType.toLowerCase().contains(searchQuery.value) ||
          item.note.toLowerCase().contains(searchQuery.value) ||
          item.reasonToApply.toLowerCase().contains(searchQuery.value);
      final matchesMember = selectedMemberFilter.value == 'All members' ||
          item.memberName == selectedMemberFilter.value;
      return matchesQuery && matchesMember;
    }).toList();
  }

  void selectTopTab(int index) {
    topTabNavIndex.value = index;
  }

  void selectSegment(int index) {
    selectedSegmentIndex.value = index;
    isSelectAllChecked.value = false;
    selectedLeaveIds.clear();
  }

  void toggleSelectAll(bool? val) {
    final bool checked = val ?? false;
    isSelectAllChecked.value = checked;
    selectedLeaveIds.clear();
    if (checked) {
      for (final item in filteredPendingLeaves) {
        selectedLeaveIds.add(item.id);
      }
    }
  }

  void toggleLeaveSelection(String id) {
    if (selectedLeaveIds.contains(id)) {
      selectedLeaveIds.remove(id);
      isSelectAllChecked.value = false;
    } else {
      selectedLeaveIds.add(id);
      if (selectedLeaveIds.length == filteredPendingLeaves.length) {
        isSelectAllChecked.value = true;
      }
    }
  }

  void toggleViewMode(bool board) {
    isBoardView.value = board;
  }

  void selectMemberFilter(String val) {
    selectedMemberFilter.value = val;
  }

  void selectTeamFilter(String val) {
    selectedTeamFilter.value = val;
  }

  void selectDateRange(String val) {
    selectedDateRange.value = val;
  }

  void selectRowsPerPage(String val) {
    rowsPerPage.value = val;
  }

  void onRequestLeave() {
    Get.toNamed(AppRoutes.requestLeave);
  }

  void onApprovePendingLeave(PendingLeaveModel item) {
    pendingLeavesList.remove(item);
    approvedLeavesList.insert(
      0,
      ApprovedLeaveModel(
        id: item.id,
        memberName: item.memberName,
        leaveType: item.leaveType,
        dates: item.dates,
        days: item.days,
        duration: item.duration,
        note: item.reasonToApply,
        reasonToApply: item.reasonToApply,
      ),
    );
    AppToast.showSuccess(
      title: 'Leave Approved',
      description: 'Leave request approved for ${item.memberName}.',
    );
  }

  void onRejectPendingLeave(PendingLeaveModel item) {
    pendingLeavesList.remove(item);
    rejectedLeavesList.insert(
      0,
      RejectedLeaveModel(
        id: item.id,
        memberName: item.memberName,
        leaveType: item.leaveType,
        dates: item.dates,
        days: item.days,
        duration: item.duration,
        note: item.reasonToApply,
        reasonToApply: item.reasonToApply,
      ),
    );
    AppToast.showInfo(
      title: 'Leave Rejected',
      description: 'Leave request rejected for ${item.memberName}.',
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
