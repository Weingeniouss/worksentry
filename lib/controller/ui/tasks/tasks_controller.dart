// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/tasks/task_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/screen/menu/tasks/widgets/new_task_list_dialog.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class TasksController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedCategoryIndex = 0.obs; // 0 = Tasks, 1 = Issues
  final RxInt selectedTimeFilterIndex =
      0.obs; // 0 = All, 1 = Today, 2 = Overdue, 3 = Tomorrow, 4 = This week, 5 = Unscheduled, 6 = Blocked
  final RxInt selectedViewModeIndex = 0.obs; // 0 = Table, 1 = Board
  final RxList<TaskGroupModel> taskGroups = <TaskGroupModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> timeFilterOptions = [
    'All',
    'Today',
    'Overdue',
    'Tomorrow',
    'This week',
    AppString.unscheduled,
    AppString.blocked,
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
    if (searchQuery.value.isEmpty && selectedTimeFilterIndex.value == 0) {
      return taskGroups;
    }

    final List<TaskGroupModel> result = [];
    for (var group in taskGroups) {
      final matchingTasks = group.tasks.where((task) {
        final titleMatch =
            task.title.toLowerCase().contains(searchQuery.value);
        final projectMatch =
            task.projectName.toLowerCase().contains(searchQuery.value);
        final codeMatch = task.code.toLowerCase().contains(searchQuery.value);
        final matchesQuery = searchQuery.value.isEmpty ||
            titleMatch ||
            projectMatch ||
            codeMatch;

        // Apply Time / Category Filter logic
        bool matchesFilter = true;
        if (selectedTimeFilterIndex.value == 5) {
          // Unscheduled
          matchesFilter = task.date.isEmpty || task.date == '—';
        } else if (selectedTimeFilterIndex.value == 6) {
          // Blocked
          matchesFilter = task.status.toLowerCase() == 'hold' ||
              task.status.toLowerCase() == 'blocked';
        }

        return matchesQuery && matchesFilter;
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

  void selectViewMode(int index) {
    selectedViewModeIndex.value = index;
  }

  void onAddTask() {
    Get.toNamed(AppRoutes.newTask);
  }

  void onAddTaskList() {
    Get.dialog(
      const NewTaskListDialog(),
      barrierDismissible: true,
    );
  }

  void onImportTasks() {
    AppToast.showInfo(
      title: AppString.importTasks,
      description: 'Opening file picker to import tasks (CSV/JSON)...',
    );
  }

  void onExportTasks() {
    AppToast.showInfo(
      title: AppString.exportTasks,
      description: 'Exporting task report...',
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: AppString.filtersLabel,
      description: 'Opening task filter options...',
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
