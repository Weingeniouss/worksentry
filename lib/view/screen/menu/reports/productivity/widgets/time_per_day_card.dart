// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/productivity_report_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TimePerDayCard extends StatelessWidget {
  const TimePerDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductivityReportController controller =
        Get.find<ProductivityReportController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedTab = controller.selectedChartTab.value;
      final bool isMemberView = controller.selectedViewSegment.value == 1;

      final String productiveVal =
          isMemberView ? '3h 29m' : AppString.productiveVal;
      final String nonProductiveVal =
          isMemberView ? '0h 00m' : AppString.nonProductiveVal;
      final String neutralVal = isMemberView ? '0h 19m' : AppString.neutralVal;
      final String inactiveVal = isMemberView ? '1h 34m' : AppString.inactiveVal;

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
            // Title: Time per day
            Text(
              AppString.timePerDayHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 14),

            // Chart vs Table Segment Toggle
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: List.generate(controller.chartTabs.length, (index) {
                  final bool isSelected = selectedTab == index;
                  final String tabTitle = controller.chartTabs[index];

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.selectChartTab(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.getCardColor(isDark)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withValues(alpha: 0.3)
                                        : Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : [],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          tabTitle,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? AppColor.primaryButton
                                : AppColor.getSubtitleTextColor(isDark),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 18),

            // Multi-Color Horizontal Bar Chart
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 14,
                child: Row(
                  children: [
                    // Productive segment (Green)
                    Expanded(
                      flex: isMemberView ? 65 : 62,
                      child: Container(color: const Color(0xFF10B981)),
                    ),
                    const SizedBox(width: 2),
                    // Neutral / Inactive segment (Slate/Gray)
                    Expanded(
                      flex: isMemberView ? 8 : 20,
                      child: Container(color: const Color(0xFF94A3B8)),
                    ),
                    const SizedBox(width: 2),
                    // Non-productive segment (Orange)
                    Expanded(
                      flex: isMemberView ? 27 : 18,
                      child: Container(color: const Color(0xFFF59E0B)),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Date Subtitle
            Text(
              AppString.dec4Label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getInputHintColor(isDark),
              ),
            ),

            const SizedBox(height: 12),

            // Breakdown Rows
            _buildBreakdownRow(
              label: AppString.productiveLabel,
              value: productiveVal,
              isDark: isDark,
              valueColor: const Color(0xFF10B981),
            ),
            const SizedBox(height: 10),
            _buildBreakdownRow(
              label: AppString.nonProductiveLabel,
              value: nonProductiveVal,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _buildBreakdownRow(
              label: AppString.neutralLabel,
              value: neutralVal,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _buildBreakdownRow(
              label: AppString.inactiveLabel,
              value: inactiveVal,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildBreakdownRow({
    required String label,
    required String value,
    required bool isDark,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: valueColor ?? AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
