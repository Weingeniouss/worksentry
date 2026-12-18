// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/reports/real_time_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class RealTimeController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<RealTimeMemberModel> membersList = <RealTimeMemberModel>[].obs;
  final RxString searchQuery = ''.obs;

  final RxString selectedStatus = 'All statuses'.obs;
  final RxString selectedProject = 'All projects'.obs;
  final RxString selectedApp = 'All apps'.obs;
  final RxString selectedMember = 'All members'.obs;

  final List<String> statusOptions = [
    'All statuses',
    'Active',
    'Idle',
    'Offline',
  ];

  final List<String> projectOptions = [
    'All projects',
    'Worksentry',
    'SVGJ',
    'TrueYou',
    'Rijori',
    'Kwinashi',
  ];

  final List<String> appOptions = [
    'All apps',
    'Antigravity IDE',
    'Google Chrome',
    'GitHub Desktop',
  ];

  final List<String> memberOptions = [
    'All members',
    'Arpit Radadiya',
    'Bhomil Rathod',
    'Fiyusha Jain',
    'Harsh Patel',
  ];

  @override
  void onInit() {
    super.onInit();
    membersList.assignAll(RealTimeMemberModel.getMockRealTimeMembers());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<RealTimeMemberModel> get filteredMembers {
    return membersList.where((member) {
      final matchesQuery = searchQuery.value.isEmpty ||
          member.name.toLowerCase().contains(searchQuery.value) ||
          member.project.toLowerCase().contains(searchQuery.value) ||
          member.task.toLowerCase().contains(searchQuery.value) ||
          member.app.toLowerCase().contains(searchQuery.value);

      bool matchesStatus = true;
      if (selectedStatus.value != 'All statuses') {
        matchesStatus = member.status.toLowerCase() == selectedStatus.value.toLowerCase();
      }

      bool matchesProject = true;
      if (selectedProject.value != 'All projects') {
        matchesProject = member.project.toLowerCase().contains(selectedProject.value.toLowerCase());
      }

      return matchesQuery && matchesStatus && matchesProject;
    }).toList();
  }

  void selectStatus(String status) {
    selectedStatus.value = status;
  }

  void selectProject(String project) {
    selectedProject.value = project;
  }

  void selectApp(String app) {
    selectedApp.value = app;
  }

  void selectMember(String member) {
    selectedMember.value = member;
  }

  void onRefresh() {
    AppToast.showInfo(
      title: 'Refresh',
      description: 'Refreshing real-time member activity...',
    );
  }

  void onExport() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting real-time activity report...',
    );
  }

  void onActivityTap(RealTimeMemberModel member) {
    AppToast.showInfo(
      title: 'Activity',
      description: 'Viewing activity logs for ${member.name}',
    );
  }

  void onScreenshotTap(RealTimeMemberModel member) {
    Get.toNamed(AppRoutes.screenshotsReport);
  }

  void onViewDetailsTap(RealTimeMemberModel member) {
    AppToast.showInfo(
      title: member.name,
      description: 'Viewing live activity details for ${member.name}',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
