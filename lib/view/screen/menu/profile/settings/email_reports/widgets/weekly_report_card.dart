// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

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
                  AppString.weeklyReportTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      controller.weeklyReportOn.value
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
                      value: controller.weeklyReportOn.value,
                      onChanged: (val) => controller.weeklyReportOn.value = val,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              AppString.weeklyReportSub,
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
              AppString.weekRunsLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              AppString.weekRunsSub,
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
              hintText: 'Select option',
              items: controller.weekRunsOptions,
              onItemSelected: (val) => controller.weeklyRuns.value = val,
            ),

            const SizedBox(height: 14),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Dropdown 2: Send on
            Text(
              AppString.sendOnLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              AppString.sendOnSub,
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
              hintText: 'Select option',
              items: controller.daysOptions,
              onItemSelected: (val) => controller.weeklySendOn.value = val,
            ),
          ],
        ),
      );
    });
  }
}
