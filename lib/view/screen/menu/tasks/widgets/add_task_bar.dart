// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/tasks_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';

class AddTaskBarSection extends StatelessWidget {
  const AddTaskBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    final TasksController controller = Get.find<TasksController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        children: [
          // Primary + Add Task Button
          CommonButton(
            text: AppString.addTask,
            onPressed: controller.onAddTask,
          ),

          const SizedBox(height: 16),

          // + Add task list link & Tray Download Icon Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: controller.onAddTaskList,
                child: const Text(
                  AppString.addTaskList,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.linkBlue,
                  ),
                ),
              ),
              IconButton(
                onPressed: controller.onDownloadTasks,
                icon: Icon(
                  Icons.file_download_outlined,
                  color: AppColor.getLabelTextColor(isDark),
                  size: 22,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Search Field Bar
          Container(
            decoration: BoxDecoration(
              color: AppColor.getInputFillColor(isDark),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColor.getInputBorderColor(isDark),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.2)
                      : Colors.black.withValues(alpha: 0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: controller.searchController,
              style: TextStyle(
                fontSize: 14,
                color: AppColor.getTitleTextColor(isDark),
              ),
              decoration: InputDecoration(
                hintText: AppString.searchTasksHint,
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: AppColor.getInputHintColor(isDark),
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: AppColor.getInputHintColor(isDark),
                  size: 22,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    Icons.tune_rounded,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  onPressed: () {},
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
