// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/new_task_list_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';

class NewTaskListDialog extends StatelessWidget {
  const NewTaskListDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final NewTaskListController controller =
        Get.isRegistered<NewTaskListController>()
            ? Get.find<NewTaskListController>()
            : Get.put(NewTaskListController());
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final bool hasNameError = controller.nameErrorText.value.isNotEmpty;

      return Dialog(
        backgroundColor: AppColor.getCardColor(isDark),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          width: Get.width * 0.9,
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row: New task list & Close Icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppString.newTaskListTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(
                      Icons.close_rounded,
                      size: 22,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              // Subtitle
              Text(
                AppString.newTaskListSub,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                  height: 1.3,
                ),
              ),

              const SizedBox(height: 18),

              // Project * (with Info Icon)
              Row(
                children: [
                  Text(
                    AppString.projectReq,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColor.getLabelTextColor(isDark),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    AppIcon.infoOutline,
                    size: 16,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Obx(
                () => CommonDropdownField(
                  label: '',
                  valueText: controller.selectedProject.value,
                  hintText: AppString.selectProjectHint,
                  onTap: () {},
                ),
              ),

              const SizedBox(height: 16),

              // Task list name * Field
              CommonInputField(
                label: AppString.taskListNameReq,
                hintText: AppString.enterTaskListNameHint,
                controller: controller.nameController,
                borderColor: hasNameError ? AppColor.errorRed : null,
              ),
              if (hasNameError) ...[
                const SizedBox(height: 6),
                Text(
                  controller.nameErrorText.value,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColor.errorRed,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],

              const SizedBox(height: 16),

              // Description Multiline Field
              CommonInputField(
                label: AppString.descriptionLabel,
                hintText: AppString.enterTaskListDescHint,
                controller: controller.descriptionController,
              ),

              const SizedBox(height: 24),

              // Bottom Action Buttons (Cancel & Create list)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(
                          color: AppColor.getInputBorderColor(isDark),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: AppColor.getCardColor(isDark),
                      ),
                      child: Text(
                        AppString.cancel,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CommonButton(
                      text: AppString.createListBtn,
                      onPressed: controller.createList,
                      height: 46,
                      borderRadius: 10,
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
}
