// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';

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
                  'Task summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      controller.taskSummaryOn.value ? 'On' : 'Off',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Switch(
                      value: controller.taskSummaryOn.value,
                      activeColor: AppColor.primaryButton,
                      onChanged: (val) => controller.taskSummaryOn.value = val,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Every working morning: completed tasks, time spent on each task, new tasks and overdue tasks.',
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

            // Send at Time Picker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Send at',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                    Text(
                      'Your company time.',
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

            // Switch: Also send on days off
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Also send on days off',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Send a summary for weekends and holidays too.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: controller.taskSummarySendOnDaysOff.value,
                  activeColor: AppColor.primaryButton,
                  onChanged: (val) => controller.taskSummarySendOnDaysOff.value = val,
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Dropdown: Group tasks by
            Text(
              'Group tasks by',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Person: what each person did. Project: what happened in each project.',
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
              hintText: 'Group tasks by',
              items: controller.taskGroupOptions,
              onItemSelected: (val) => controller.taskSummaryGroupBy.value = val,
            ),

            const SizedBox(height: 14),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Checkboxes: What is in the email
            Text(
              'What is in the email',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'A short summary is always at the top. Include:',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 10),

            _buildCheckboxRow(
              title: 'Completed tasks',
              value: controller.taskCompletedChecked.value,
              onChanged: (val) => controller.taskCompletedChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: 'Time spent on tasks',
              value: controller.taskTimeSpentChecked.value,
              onChanged: (val) => controller.taskTimeSpentChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: 'New tasks',
              value: controller.taskNewTasksChecked.value,
              onChanged: (val) => controller.taskNewTasksChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: 'Overdue tasks',
              value: controller.taskOverdueChecked.value,
              onChanged: (val) => controller.taskOverdueChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildCheckboxRow(
              title: 'Time tracked with no task',
              value: controller.taskTimeTrackedNoTaskChecked.value,
              onChanged: (val) => controller.taskTimeTrackedNoTaskChecked.value = val ?? false,
              isDark: isDark,
            ),

            const SizedBox(height: 16),

            // Soft Purple Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColor.getNavActiveBgColor(isDark),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Next task summary:',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryButton,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Tue 22 Dec, covering Mon 21 Dec',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColor.primaryButton,
                    ),
                  ),
                ],
              ),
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
