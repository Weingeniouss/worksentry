// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/attendance/attendance_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/screen/menu/reports/screenshots/widgets/date_picker_modal_sheet.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AttendanceController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedSegmentIndex = 0.obs;
  final RxList<AttendanceMemberModel> membersList =
      <AttendanceMemberModel>[].obs;
  final RxString searchQuery = ''.obs;

  final RxString selectedMember = 'All members'.obs;
  final RxString selectedProject = 'All projects'.obs;
  final RxString selectedTeam = 'All teams'.obs;
  final RxString selectedStatus = 'All'.obs;
  final RxString selectedDate = 'December 18th, 2026'.obs;

  final List<String> membersListOptions = [
    'All members',
    'Arpit Radadiya',
    'Bhomil Rathod',
    'Fiyusha Jain',
    'Harsh Vyas',
    'Harsh Patel',
    'Het Lodariya',
    'Ketan Mehta',
  ];

  final List<String> projectsListOptions = [
    'All projects',
    'USST',
    'Veer Diamond',
    'Worksentry',
    'SVGJ',
    'Ratna',
    'Goyam Exports',
  ];

  final List<String> teamsListOptions = [
    'All teams',
    'Development',
    'Design',
    'QA',
    'Management',
  ];

  final List<String> statusListOptions = [
    'All',
    'Present',
    'Absent',
    'Late',
    'Left early',
    'On time',
  ];

  @override
  void onInit() {
    super.onInit();
    membersList.assignAll(AttendanceMemberModel.getMockData());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<AttendanceMemberModel> get filteredMembers {
    return membersList.where((member) {
      final nameMatches =
          searchQuery.value.isEmpty || member.name.toLowerCase().contains(searchQuery.value);
      final projectMatches =
          searchQuery.value.isEmpty || member.project.toLowerCase().contains(searchQuery.value);
      final matchesQuery = nameMatches || projectMatches;

      bool matchesMemberFilter = true;
      if (selectedMember.value != 'All members') {
        matchesMemberFilter = member.name.toLowerCase() == selectedMember.value.toLowerCase();
      }

      bool matchesProjectFilter = true;
      if (selectedProject.value != 'All projects') {
        matchesProjectFilter = member.project.toLowerCase().contains(selectedProject.value.toLowerCase());
      }

      return matchesQuery && matchesMemberFilter && matchesProjectFilter;
    }).toList();
  }

  void selectSegment(int index) {
    selectedSegmentIndex.value = index;
  }

  void selectMember(String member) {
    selectedMember.value = member;
  }

  void selectProject(String project) {
    selectedProject.value = project;
  }

  void selectTeam(String team) {
    selectedTeam.value = team;
  }

  void selectStatus(String status) {
    selectedStatus.value = status;
  }

  void selectDate(String date) {
    selectedDate.value = date;
  }

  void previousDay() {
    AppToast.showInfo(
      title: 'Previous Day',
      description: 'Navigating to previous day attendance...',
    );
  }

  void nextDay() {
    AppToast.showInfo(
      title: 'Next Day',
      description: 'Navigating to next day attendance...',
    );
  }

  void openDatePickerModal() {
    Get.dialog(
      DatePickerModalSheet(
        currentSelectedDate: selectedDate.value,
        onDateSelected: selectDate,
      ),
      barrierDismissible: true,
    );
  }

  void onTodayTap() {
    selectedDate.value = 'December 18th, 2026';
    AppToast.showInfo(
      title: 'Today',
      description: 'Reset date to today',
    );
  }

  void onRefresh() {
    AppToast.showInfo(
      title: 'Refresh',
      description: 'Refreshing attendance records...',
    );
  }

  void onExport() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting attendance report...',
    );
  }

  void onFilterByStatus() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening status filter options...',
    );
  }

  void onViewAttendanceSummary() {
    Get.toNamed(AppRoutes.teamOverview);
  }

  void onOptionTap(String title) {
    final String cleanTitle = title.trim();

    if (cleanTitle == AppString.manualTime.replaceAll('\n', ' ') ||
        cleanTitle.contains('Manual')) {
      Get.toNamed(AppRoutes.manualTime);
      return;
    }

    if (cleanTitle == AppString.idleTime || cleanTitle.contains('Idle')) {
      Get.toNamed(AppRoutes.screenshotsReport);
      return;
    }

    if (cleanTitle == AppString.leave || cleanTitle.contains('Leave')) {
      Get.toNamed(AppRoutes.leave);
      return;
    }

    if (cleanTitle == AppString.holidays || cleanTitle.contains('Holidays')) {
      Get.toNamed(AppRoutes.holidays);
      return;
    }

    if (cleanTitle == AppString.breaks || cleanTitle.contains('Breaks')) {
      Get.toNamed(AppRoutes.breaks);
      return;
    }

    AppToast.showInfo(
      title: title,
      description: 'Navigating to $title page...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
