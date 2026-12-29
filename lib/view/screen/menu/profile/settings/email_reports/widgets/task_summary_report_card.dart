// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class TaskSummaryReportCard extends StatelessWidget {
  const TaskSummaryReportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final EmailReportsController controller = Get.find<EmailReportsController>();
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
            // Header Row: Task summary | On Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppString.taskSummaryTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      controller.taskSummaryOn.value
                          ? AppString.onState
                          : AppString.offState,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                    const SizedBox(width: 6),
                    CommonSwitch(
                      value: controller.taskSummaryOn.value,
                      onChanged: (val) => controller.taskSummaryOn.value = val,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              AppString.taskSummarySub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Send at Time Picker Box
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppString.sendAtLabel,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                    Text(
                      AppString.yourCompanyTimeLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColor.getInputFillColor(isDark),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColor.getInputBorderColor(isDark),
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        controller.taskSummarySendAt.value,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.access_time_rounded,
                        size: 16,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 12),

            // Switch Row: Also send on days off
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.alsoSendOnDaysOffLabel,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppString.taskSummarySendOnDaysOffSub,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
                CommonSwitch(
                  value: controller.taskSummarySendOnDaysOff.value,
                  onChanged: (val) => controller.taskSummarySendOnDaysOff.value = val,
                ),
              ],
            ),

            const SizedBox(height: 14),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Dropdown: Group tasks by
            Text(
              AppString.groupTasksByLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              AppString.groupTasksBySub,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 8),
            CommonDropdownField(
              label: '',
              valueText: controller.taskSummaryGroupBy.value,
              hintText: 'Select option',
              items: controller.taskGroupOptions,
              onItemSelected: (val) => controller.taskSummaryGroupBy.value = val,
            ),

            const SizedBox(height: 14),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Included tasks checklist
            Text(
              AppString.taskSummaryIncludedIntro,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 10),

            _buildCheckboxRow(
              title: AppString.completedTasksLabel,
              value: controller.taskCompletedChecked.value,
              onChanged: (val) => controller.taskCompletedChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: AppString.timeSpentOnTasksLabel,
              value: controller.taskTimeSpentChecked.value,
              onChanged: (val) => controller.taskTimeSpentChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: AppString.newTasksLabel,
              value: controller.taskNewTasksChecked.value,
              onChanged: (val) => controller.taskNewTasksChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: AppString.overdueTasksLabel,
              value: controller.taskOverdueChecked.value,
              onChanged: (val) => controller.taskOverdueChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: AppString.timeTrackedNoTaskLabel,
              value: controller.taskTimeTrackedNoTaskChecked.value,
              onChanged: (val) => controller.taskTimeTrackedNoTaskChecked.value = val ?? false,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCheckboxRow({
    required String title,
    required bool value,
    required ValueChanged<bool?> onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: value,
              activeColor: AppColor.primaryButton,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              onChanged: onChanged,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
