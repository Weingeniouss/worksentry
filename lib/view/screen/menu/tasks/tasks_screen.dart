// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/tasks_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_padding.dart';

import 'widgets/add_task_bar.dart';
import 'widgets/task_group_section.dart';
import 'widgets/tasks_category_toggle.dart';
import 'widgets/tasks_header.dart';
import 'widgets/tasks_time_filter_bar.dart';
import 'widgets/tasks_view_mode_toggle.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TasksController controller = Get.isRegistered<TasksController>()
        ? Get.find<TasksController>()
        : Get.put(TasksController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonPadding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header
            const TasksHeader(),

            SizedBox(height: Get.height * 0.022),

            taskScreenData(themeController, controller),
          ],
        ),
      ),
    );
  }
}

Widget taskScreenData(
  ThemeController themeController,
  TasksController controller,
) {
  return Column(
    children: [
      // Greeting Summary Header: Keep work moving & Table/Board Toggle
      Obx(() {
        final bool isDark = themeController.isDarkMode.value;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppString.keepWorkMoving,
                    style: TextStyle(
                      fontSize: Get.width * 0.075,
                      fontWeight: FontWeight.w800,
                      color: AppColor.getTitleTextColor(isDark),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppString.tasksSummarySub,
                    style: TextStyle(
                      fontSize: Get.width * 0.033,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ),
            ),
            const TasksViewModeToggle(),
          ],
        );
      }),

      SizedBox(height: Get.height * 0.022),

      // Tasks vs Issues Category Toggle
      const TasksCategoryToggle(),

      SizedBox(height: Get.height * 0.016),

      // Time Filter Bar (All, Today, Overdue, Tomorrow, This week, Unscheduled, Blocked)
      const TasksTimeFilterBar(),

      SizedBox(height: Get.height * 0.022),

      // Add Task Button, Add Task List link, Download icon & Search Field
      const AddTaskBarSection(),

      SizedBox(height: Get.height * 0.025),

      // Task Group Sections List
      Obx(() {
        final groups = controller.filteredTaskGroups;
        return Column(
          children: groups.map<Widget>((group) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: TaskGroupSection(group: group),
            );
          }).toList(),
        );
      }),

      SizedBox(height: Get.height * 0.018),
    ],
  );
}
