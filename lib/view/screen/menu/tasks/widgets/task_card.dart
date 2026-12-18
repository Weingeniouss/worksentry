// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/tasks/task_model.dart';
import 'package:worksentry/view/utils/app_color.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColor.getCardColor(isDark),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppColor.getInputBorderColor(isDark),
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.2)
                    : Colors.black.withValues(alpha: 0.02),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Code & Project Subtitle
              Text(
                '${task.code} · ${task.projectName}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),

              const SizedBox(height: 8),

              // Task Title
              Text(
                task.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                  height: 1.25,
                ),
              ),

              const SizedBox(height: 12),

              // Status & Priority Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    task.status,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: _getStatusColor(task.status),
                    ),
                  ),
                  Text(
                    'Priority: ${task.priority}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Date & Assignee Initials Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 18,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        task.date,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),

                  // Assignee Initials Badge
                  Text(
                    task.assigneeInitials,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColor.linkBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
      case 'open':
        return AppColor.linkBlue;
      case 'hold':
        return AppColor.warningOrange;
      case 'blocked':
        return AppColor.errorRed;
      case 'completed':
        return AppColor.successGreen;
      default:
        return AppColor.linkBlue;
    }
  }
}
