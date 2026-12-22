// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class PointSomeoneOutCard extends StatelessWidget {
  const PointSomeoneOutCard({super.key});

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
            Text(
              'When to point someone out',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Weekly and monthly reports list a person only when something happens several times. For example, "Late 3 days" lists anyone late on 3 or more days of the week. Untick a line to never show it.',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 12),

            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: controller.resetThresholdsToDefault,
                child: const Text(
                  'Reset to defaults',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryButton,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
              height: 1,
            ),
            const SizedBox(height: 12),

            // Table Header Row: Person | Weekly | Monthly
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Person',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ),
                SizedBox(
                  width: 55,
                  child: Center(
                    child: Text(
                      'Weekly',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 55,
                  child: Center(
                    child: Text(
                      'Monthly',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Threshold Rows
            _buildThresholdRow(
              title: 'Absent without leave, days',
              isChecked: controller.absentThresholdChecked.value,
              weeklyVal: '${controller.absentWeeklyDays.value}',
              monthlyVal: '${controller.absentMonthlyDays.value}',
              onCheckChanged: (val) => controller.absentThresholdChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildThresholdRow(
              title: 'Late, days',
              isChecked: controller.lateThresholdChecked.value,
              weeklyVal: '${controller.lateWeeklyDays.value}',
              monthlyVal: '${controller.lateMonthlyDays.value}',
              onCheckChanged: (val) => controller.lateThresholdChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildThresholdRow(
              title: 'Left early, days',
              isChecked: controller.leftEarlyThresholdChecked.value,
              weeklyVal: '${controller.leftEarlyWeeklyDays.value}',
              monthlyVal: '${controller.leftEarlyMonthlyDays.value}',
              onCheckChanged: (val) => controller.leftEarlyThresholdChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildThresholdRow(
              title: 'Low activity, days',
              isChecked: controller.lowActivityThresholdChecked.value,
              weeklyVal: '${controller.lowActivityWeeklyDays.value}',
              monthlyVal: '${controller.lowActivityMonthlyDays.value}',
              onCheckChanged: (val) => controller.lowActivityThresholdChecked.value = val ?? false,
              isDark: isDark,
            ),
            _buildThresholdRow(
              title: 'Under expected hours, by more than %',
              isChecked: controller.underHoursThresholdChecked.value,
              weeklyVal: '${controller.underHoursWeeklyPercent.value}',
              monthlyVal: '${controller.underHoursMonthlyPercent.value}',
              onCheckChanged: (val) => controller.underHoursThresholdChecked.value = val ?? false,
              isDark: isDark,
            ),

            const SizedBox(height: 12),
            Text(
              'Late and left early use your start/end times and allowed margin from Attendance settings. Low activity uses your low activity level. Leave and holidays are not counted.',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
                color: AppColor.getInputHintColor(isDark),
                height: 1.3,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildThresholdRow({
    required String title,
    required bool isChecked,
    required String weeklyVal,
    required String monthlyVal,
    required ValueChanged<bool?> onCheckChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: isChecked,
              activeColor: AppColor.primaryButton,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              onChanged: onCheckChanged,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
          ),
          SizedBox(
            width: 55,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                weeklyVal,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 55,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                monthlyVal,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
