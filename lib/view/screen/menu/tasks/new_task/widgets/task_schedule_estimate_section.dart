// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/new_task_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';

class TaskScheduleEstimateSection extends StatelessWidget {
  const TaskScheduleEstimateSection({super.key});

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
              AppString.scheduleEstimateHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.scheduleEstimateSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 18),

            // Start date Dropdown
            CommonDropdownField(
              label: AppString.startDateLabel,
              valueText: controller.selectedStartDate.value,
              hintText: AppString.pickADayHint,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Due date Dropdown
            CommonDropdownField(
              label: AppString.dueDateLabel,
              valueText: controller.selectedDueDate.value,
              hintText: AppString.pickADayHint,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Estimate * Field Row (0 hrs | 0 min)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.estimateReq,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getLabelTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: CommonInputField(
                        label: '',
                        hintText: AppString.zeroHrs,
                        controller: controller.hoursController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CommonInputField(
                        label: '',
                        hintText: AppString.zeroMin,
                        controller: controller.minsController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
