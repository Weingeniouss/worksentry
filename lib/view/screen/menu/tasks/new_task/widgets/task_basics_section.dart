// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/new_task_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/profile/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';

class TaskBasicsSection extends StatelessWidget {
  const TaskBasicsSection({super.key});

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
              AppString.basicsHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.taskBasicsSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 18),

            // Project * Dropdown
            CommonDropdownField(
              label: AppString.projectReq,
              valueText: controller.selectedProject.value,
              hintText: AppString.selectProjectHint,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Task list Dropdown
            CommonDropdownField(
              label: AppString.taskListLabel,
              valueText: controller.selectedTaskList.value,
              hintText: AppString.noTaskListHint,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Type Dropdown
            CommonDropdownField(
              label: AppString.typeReq,
              valueText: controller.selectedType.value,
              hintText: AppString.newDevelopmentType,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Task name * Field
            Obx(() {
              final bool hasError =
                  controller.taskNameErrorText.value.isNotEmpty;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonInputField(
                    label: AppString.taskNameReq,
                    hintText: AppString.enterTaskNameHint,
                    controller: controller.taskNameController,
                    borderColor: hasError ? AppColor.errorRed : null,
                  ),
                  if (hasError) ...[
                    const SizedBox(height: 6),
                    Text(
                      controller.taskNameErrorText.value,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColor.errorRed,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ],
              );
            }),

            const SizedBox(height: 16),

            // Description Multiline Field
            CommonInputField(
              label: AppString.descriptionLabel,
              hintText: AppString.enterDescriptionHint,
              controller: controller.descriptionController,
            ),
          ],
        ),
      );
    });
  }
}
