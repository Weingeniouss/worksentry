// ignore_for_file: deprecated_member_use
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/productivity_report_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TimePerDayCard extends StatelessWidget {
  const TimePerDayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductivityReportController controller =
        Get.isRegistered<ProductivityReportController>()
            ? Get.find<ProductivityReportController>()
            : Get.put(ProductivityReportController());
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedTab = controller.selectedChartTab.value;
      final bool isMemberView = controller.selectedViewSegment.value == 1;

      final String productiveVal = isMemberView
          ? '3h 29m'
          : AppString.productiveVal;
      final String nonProductiveVal = isMemberView
          ? '0h 00m'
          : AppString.nonProductiveVal;
      final String neutralVal = isMemberView ? '0h 19m' : AppString.neutralVal;
      final String inactiveVal = isMemberView
          ? '1h 34m'
          : AppString.inactiveVal;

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
            // Top Header: Title & Chart / Table Toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      AppString.timePerDayHeader,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      AppIcon.infoOutline,
                      size: 18,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ],
                ),

                // Chart vs Table Segment Pill Button
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: AppColor.getSegmentTrackColor(isDark),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColor.getInputBorderColor(isDark),
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => controller.selectChartTab(0),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: selectedTab == 0
                                ? AppColor.getCardColor(isDark)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: selectedTab == 0
                                ? [
                                    BoxShadow(
                                      color: isDark
                                          ? Colors.black.withValues(alpha: 0.3)
                                          : Colors.black.withValues(
                                              alpha: 0.05,
                                            ),
                                      blurRadius: 3,
                                      offset: const Offset(0, 1),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            children: [
                              Icon(
                                AppIcon.barChart,
                                size: 14,
                                color: selectedTab == 0
                                    ? AppColor.primaryButton
                                    : AppColor.getSubtitleTextColor(isDark),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                AppString.chartTab,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: selectedTab == 0
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selectedTab == 0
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
                      GestureDetector(
                        onTap: () => controller.selectChartTab(1),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: selectedTab == 1
                                ? AppColor.getCardColor(isDark)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: selectedTab == 1
                                ? [
                                    BoxShadow(
                                      color: isDark
                                          ? Colors.black.withValues(alpha: 0.3)
                                          : Colors.black.withValues(
                                              alpha: 0.05,
                                            ),
                                      blurRadius: 3,
                                      offset: const Offset(0, 1),
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            children: [
                              Icon(
                                AppIcon.tableChart,
                                size: 14,
                                color: selectedTab == 1
                                    ? AppColor.primaryButton
                                    : AppColor.getSubtitleTextColor(isDark),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                AppString.tableTab,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: selectedTab == 1
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selectedTab == 1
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
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Legend Indicator Responsive Wrap
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                _buildLegendItem(
                  AppColor.productiveGreen,
                  AppString.productiveLabel,
                  isDark,
                ),
                _buildLegendItem(
                  AppColor.nonProductiveRed,
                  AppString.nonProductiveLabel,
                  isDark,
                ),
                _buildLegendItem(
                  AppColor.neutralSlate,
                  AppString.neutralLabel,
                  isDark,
                ),
                _buildLegendItem(
                  AppColor.inactiveAmber,
                  AppString.inactiveLabel,
                  isDark,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Chart View vs Table View
            if (selectedTab == 0)
              _buildStackedBarChart(isDark)
            else
              _buildTableView(
                isDark,
                productiveVal,
                nonProductiveVal,
                neutralVal,
                inactiveVal,
              ),
          ],
        ),
      );
    });
  }

  Widget _buildLegendItem(Color color, String label, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ],
    );
  }

  Widget _buildStackedBarChart(bool isDark) {
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.center,
          maxY: 100,
          minY: 0,
          groupsSpace: 12,
          barTouchData: BarTouchData(enabled: true),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 25,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppColor.getInputBorderColor(isDark)
                    .withValues(alpha: 0.5),
                strokeWidth: 1.0,
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 42,
                interval: 25,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '${value.toInt()}h',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Dec 17',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [
                BarChartRodData(
                  toY: 98,
                  width: 24,
                  borderRadius: BorderRadius.circular(4),
                  rodStackItems: [
                    BarChartRodStackItem(0, 60, AppColor.productiveGreen),
                    BarChartRodStackItem(61, 80, AppColor.neutralSlate),
                    BarChartRodStackItem(81, 98, AppColor.inactiveAmber),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableView(
    bool isDark,
    String productiveVal,
    String nonProductiveVal,
    String neutralVal,
    String inactiveVal,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.dec4Label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColor.getInputHintColor(isDark),
          ),
        ),
        const SizedBox(height: 12),
        _buildBreakdownRow(
          label: AppString.productiveLabel,
          value: productiveVal,
          isDark: isDark,
          valueColor: AppColor.successGreen,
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
    );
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
