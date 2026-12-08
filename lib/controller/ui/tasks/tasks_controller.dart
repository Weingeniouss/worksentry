// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/tasks/task_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class TasksController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedCategoryIndex = 0.obs; // 0 = Tasks, 1 = Issues
  final RxInt selectedTimeFilterIndex = 0.obs; // 0 = All, 1 = Today, 2 = Overdue, 3 = Tomorrow, 4 = This week
  final RxList<TaskGroupModel> taskGroups = <TaskGroupModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> timeFilterOptions = [
    'All',
    'Today',
    'Overdue',
    'Tomorrow',
    'This week',
  ];

  @override
  void onInit() {
    super.onInit();
    taskGroups.assignAll(TaskGroupModel.getMockTaskGroups());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<TaskGroupModel> get filteredTaskGroups {
    if (searchQuery.value.isEmpty) {
      return taskGroups;
    }

    final List<TaskGroupModel> result = [];
    for (var group in taskGroups) {
      final matchingTasks = group.tasks.where((task) {
        final titleMatch = task.title.toLowerCase().contains(searchQuery.value);
        final projectMatch = task.projectName.toLowerCase().contains(searchQuery.value);
        final codeMatch = task.code.toLowerCase().contains(searchQuery.value);
        return titleMatch || projectMatch || codeMatch;
      }).toList();

      if (matchingTasks.isNotEmpty) {
        result.add(TaskGroupModel(
          groupName: group.groupName,
          count: matchingTasks.length,
          tasks: matchingTasks,
        ));
      }
    }
    return result;
  }

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  void selectTimeFilter(int index) {
    selectedTimeFilterIndex.value = index;
  }

  void onAddTask() {
    AppToast.showSuccess(
      title: 'New Task',
      description: 'Opening task creation form...',
    );
  }

  void onAddTaskList() {
    AppToast.showInfo(
      title: 'Task List',
      description: 'Opening task list creation dialog...',
    );
  }

  void onDownloadTasks() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting task report...',
    );
  }

  void onTaskTap(TaskModel task) {
    AppToast.showInfo(
      title: task.title,
      description: 'Viewing task details for ${task.code}',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
