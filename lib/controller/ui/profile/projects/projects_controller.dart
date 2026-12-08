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

  @override
  void onInit() {
    super.onInit();
    projectsList.assignAll(ProjectModel.getMockProjects());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<ProjectModel> get filteredProjects {
    if (searchQuery.value.isEmpty) {
      return projectsList;
    }
    return projectsList.where((project) {
      return project.name.toLowerCase().contains(searchQuery.value);
    }).toList();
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
