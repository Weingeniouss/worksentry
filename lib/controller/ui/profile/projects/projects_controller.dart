// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/project_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ProjectsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<ProjectModel> projectsList = <ProjectModel>[].obs;
  final RxString searchQuery = ''.obs;

  final RxInt selectedTab = 0.obs; // 0 = Active, 1 = Archived
  final RxString selectedStatus = 'All statuses'.obs;
  final RxInt selectedViewMode = 0.obs; // 0 = Table, 1 = Board

  final List<String> statusOptions = [
    'All statuses',
    'Active',
    'Open',
    'On hold',
    'Completed',
  ];

  @override
  void onInit() {
    super.onInit();
    projectsList.assignAll(ProjectModel.getMockProjects());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<ProjectModel> get filteredProjects {
    return projectsList.where((project) {
      final matchesQuery = searchQuery.value.isEmpty ||
          project.name.toLowerCase().contains(searchQuery.value);

      return matchesQuery;
    }).toList();
  }

  void selectTab(int index) {
    selectedTab.value = index;
  }

  void selectStatus(String status) {
    selectedStatus.value = status;
  }

  void selectViewMode(int index) {
    selectedViewMode.value = index;
  }

  void onExport() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting projects data...',
    );
  }

  void onColumnsTap() {
    AppToast.showInfo(
      title: 'Columns',
      description: 'Customizing table columns...',
    );
  }

  void onNewProject() {
    Get.toNamed(AppRoutes.newProject);
  }

  void onProjectTap(ProjectModel project) {
    AppToast.showInfo(
      title: project.name,
      description: 'Viewing details for ${project.name}',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
