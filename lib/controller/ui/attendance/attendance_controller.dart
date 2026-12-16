// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/attendance/attendance_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AttendanceController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedSegmentIndex = 0.obs;
  final RxList<AttendanceMemberModel> membersList =
      <AttendanceMemberModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    membersList.assignAll(AttendanceMemberModel.getMockData());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<AttendanceMemberModel> get filteredMembers {
    if (searchQuery.value.isEmpty) {
      return membersList;
    }
    return membersList.where((member) {
      final nameMatches =
          member.name.toLowerCase().contains(searchQuery.value);
      final projectMatches =
          member.project.toLowerCase().contains(searchQuery.value);
      return nameMatches || projectMatches;
    }).toList();
  }

  void selectSegment(int index) {
    selectedSegmentIndex.value = index;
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
