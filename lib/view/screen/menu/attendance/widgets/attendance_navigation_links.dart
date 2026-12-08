// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/attendance/attendance_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';

class AttendanceNavigationLinks extends StatelessWidget {
  const AttendanceNavigationLinks({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceController controller = Get.find<AttendanceController>();
    final ThemeController themeController = Get.find<ThemeController>();

    final List<String> navOptions = [
      AppString.manualTime.replaceAll('\n', ' '),
      AppString.idleTime,
      AppString.leave,
      AppString.holidays,
      AppString.breaks,
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pagination Indicator Text
          Text(
            AppString.rowsPerPageText,
            style: TextStyle(
              fontSize: 12,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),

          const SizedBox(height: 16),

          // Primary View Attendance Summary Button
          CommonButton(
            text: AppString.viewAttendanceSummary,
            onPressed: controller.onViewAttendanceSummary,
          ),

          const SizedBox(height: 20),

          // 5 Navigation Option Cards
          Column(
            children: navOptions.map((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _buildOptionCard(
                  title: option,
                  isDark: isDark,
                  onTap: () => controller.onOptionTap(option),
                ),
              );
            }).toList(),
          ),
        ],
      );
    });
  }

  Widget _buildOptionCard({
    required String title,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: AppColor.getInputHintColor(isDark),
            ),
          ],
        ),
      ),
    );
  }
}
