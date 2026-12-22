// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/new_task_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TaskStatusPeopleSection extends StatelessWidget {
  const TaskStatusPeopleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final NewTaskController controller = Get.find<NewTaskController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(20),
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
            // Section Header & Subtitle
            Text(
              AppString.statusAndPeopleHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.statusAndPeopleSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 18),

            // Status Dropdown
            CommonDropdownField(
              label: AppString.statusReq.replaceAll(' *', ''),
              valueText: controller.selectedStatus.value,
              hintText: AppString.openStatus,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Priority Dropdown
            CommonDropdownField(
              label: AppString.priorityLabel,
              valueText: controller.selectedPriority.value,
              hintText: AppString.nonePriority,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Assignees Dropdown
            CommonDropdownField(
              label: AppString.assigneesLabel,
              valueText: controller.selectedAssignees.value,
              hintText: AppString.addAssigneesBtn,
              onTap: () {},
            ),
          ],
        ),
      );
    });
  }
}
