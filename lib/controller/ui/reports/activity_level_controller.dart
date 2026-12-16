// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/reports/activity_level_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ActivityLevelController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedViewSegment = 0.obs; // 0 = Projects, 1 = Members
  final RxList<ActivityByProjectModel> activityProjectsList =
      <ActivityByProjectModel>[].obs;
  final RxList<ActivityByMemberModel> activityMembersList =
      <ActivityByMemberModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> viewSegments = ['Projects', 'Members'];

  @override
  void onInit() {
    super.onInit();
    activityProjectsList
        .assignAll(ActivityByProjectModel.getMockActivityByProjects());
    activityMembersList
        .assignAll(ActivityByMemberModel.getMockActivityByMembers());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<ActivityByProjectModel> get filteredActivityProjects {
    if (searchQuery.value.isEmpty) {
      return activityProjectsList;
    }
    return activityProjectsList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.projectName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  List<ActivityByMemberModel> get filteredActivityMembers {
    if (searchQuery.value.isEmpty) {
      return activityMembersList;
    }
    return activityMembersList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening activity level filter settings...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export Activity',
      description: 'Exporting activity report...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
