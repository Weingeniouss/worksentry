// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';

class WeeklyReportCard extends StatelessWidget {
  const WeeklyReportCard({super.key});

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
            // Header Row: Weekly report | On Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Weekly report',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      controller.weeklyReportOn.value ? 'On' : 'Off',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Switch(
                      value: controller.weeklyReportOn.value,
                      activeColor: AppColor.primaryButton,
                      onChanged: (val) => controller.weeklyReportOn.value = val,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Once a week: how the week went compared with the week before, and people who were late or absent several times.',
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

            // Dropdown 1: Week runs
            Text(
              'Week runs',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Which 7 days count as one week. Most companies use Monday to Sunday.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 8),
            CommonDropdownField(
              label: '',
              valueText: controller.weeklyRuns.value,
              hintText: 'Select week run',
              items: controller.weekRunsOptions,
              onItemSelected: (val) => controller.weeklyRuns.value = val,
            ),

            const SizedBox(height: 14),

            // Dropdown 2: Send on
            Text(
              'Send on',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'The report covers the last full week before this day.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 8),
            CommonDropdownField(
              label: '',
              valueText: controller.weeklySendOn.value,
              hintText: 'Select day',
              items: controller.daysOptions,
              onItemSelected: (val) => controller.weeklySendOn.value = val,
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
                        controller.weeklySendAt.value,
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
                    'Next weekly report:',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColor.primaryButton,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Mon 28 Dec, covering 21–27 Dec',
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
}
