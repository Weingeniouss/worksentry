// ignore_for_file: deprecated_member_use
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ProductivityDonutChartCard extends StatelessWidget {
  const ProductivityDonutChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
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
            // Title Header with Info Icon
            Row(
              children: [
                Text(
                  AppString.productivity,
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

            const SizedBox(height: 4),

            // Date Subtitle
            Text(
              AppString.todayHeader,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getInputHintColor(isDark),
              ),
            ),

            const SizedBox(height: 14),

            // Trend Subtitle
            const Text(
              AppString.productivityTrendNote,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: AppColor.successGreen,
              ),
            ),

            const SizedBox(height: 18),

            // Row: fl_chart PieChart Donut on Left & Legend List on Right
            Row(
              children: [
                // fl_chart Donut Chart Stack
                SizedBox(
                  width: 120,
                  height: 120,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          sectionsSpace: 3,
                          centerSpaceRadius: 40,
                          startDegreeOffset: -90,
                          sections: [
                            PieChartSectionData(
                              color: AppColor.productiveGreen,
                              value: 42,
                              title: '',
                              radius: 18,
                            ),
                            PieChartSectionData(
                              color: AppColor.inactiveAmber,
                              value: 10,
                              title: '',
                              radius: 18,
                            ),
                            PieChartSectionData(
                              color: AppColor.neutralSlate,
                              value: 11,
                              title: '',
                              radius: 18,
                            ),
                            PieChartSectionData(
                              color: AppColor.nonProductiveRed,
                              value: 1,
                              title: '',
                              radius: 18,
                            ),
                          ],
                        ),
                      ),
                      // Inner Center Text (42% productive)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '42%',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColor.getTitleTextColor(isDark),
                              height: 1.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            AppString.productiveLabelLower,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                // Legend List on Right
                Expanded(
                  child: Column(
                    children: [
                      _buildLegendRow(
                        color: AppColor.productiveGreen,
                        label: AppString.productiveLabel,
                        percentText: '42%',
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                      _buildLegendRow(
                        color: AppColor.nonProductiveRed,
                        label: AppString.nonProductiveLabel,
                        percentText: '1%',
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                      _buildLegendRow(
                        color: AppColor.neutralSlate,
                        label: AppString.neutralLabel,
                        percentText: '11%',
                        isDark: isDark,
                      ),
                      const SizedBox(height: 10),
                      _buildLegendRow(
                        color: AppColor.inactiveAmber,
                        label: AppString.inactiveLabel,
                        percentText: '10%',
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildLegendRow({
    required Color color,
    required String label,
    required String percentText,
    required bool isDark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        Text(
          percentText,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
