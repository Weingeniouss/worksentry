// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/tasks_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TasksViewModeToggle extends StatelessWidget {
  const TasksViewModeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final TasksController controller = Get.find<TasksController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedMode = controller.selectedViewModeIndex.value;

      return Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColor.getSegmentTrackColor(isDark),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Table Mode Option
            GestureDetector(
              onTap: () => controller.selectViewMode(0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selectedMode == 0
                      ? AppColor.getCardColor(isDark)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: selectedMode == 0
                      ? [
                          BoxShadow(
                            color: isDark
                                ? Colors.black.withValues(alpha: 0.3)
                                : Colors.black.withValues(alpha: 0.05),
                            blurRadius: 3,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.table_rows_outlined,
                      size: 16,
                      color: selectedMode == 0
                          ? AppColor.primaryButton
                          : AppColor.getSubtitleTextColor(isDark),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      AppString.tableMode,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: selectedMode == 0
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selectedMode == 0
                            ? (isDark
                                ? AppColor.white
                                : AppColor.primaryButton)
                            : AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Board Mode Option
            GestureDetector(
              onTap: () => controller.selectViewMode(1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selectedMode == 1
                      ? AppColor.getCardColor(isDark)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: selectedMode == 1
                      ? [
                          BoxShadow(
                            color: isDark
                                ? Colors.black.withValues(alpha: 0.3)
                                : Colors.black.withValues(alpha: 0.05),
                            blurRadius: 3,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.view_week_outlined,
                      size: 16,
                      color: selectedMode == 1
                          ? AppColor.primaryButton
                          : AppColor.getSubtitleTextColor(isDark),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      AppString.boardMode,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: selectedMode == 1
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selectedMode == 1
                            ? (isDark
                                ? AppColor.white
                                : AppColor.primaryButton)
                            : AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
