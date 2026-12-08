// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/tasks_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/tasks/task_model.dart';
import 'package:worksentry/view/utils/app_color.dart';

import 'task_card.dart';

class TaskGroupSection extends StatelessWidget {
  final TaskGroupModel group;

  const TaskGroupSection({
    super.key,
    required this.group,
  });

  @override
  Widget build(BuildContext context) {
    final TasksController controller = Get.find<TasksController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Group Title Header & Count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                group.groupName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              Text(
                '${group.count}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Group Tasks Cards
          Column(
            children: group.tasks.map((task) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: TaskCard(
                  task: task,
                  onTap: () => controller.onTaskTap(task),
                ),
              );
            }).toList(),
          ),
        ],
      );
    });
  }
}
