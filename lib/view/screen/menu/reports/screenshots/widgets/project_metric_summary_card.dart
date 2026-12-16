// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class ProjectMetricSummaryCard extends StatelessWidget {
  const ProjectMetricSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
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
            // Project Title Header
            Text(
              'Veer Diamond',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 14),

            _buildMetricRow('Total', '4h 57m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Tracked', '3h 32m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Productive', '3h 13m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Non-productive', '0h 00m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Inactive', '1h 25m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Manual (approved)', '0h 00m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Idle (approved)', '0h 47m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Break', '0h 00m', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Productive %', '25.29%', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Non-productive %', '0%', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Neutral %', '2.49%', isDark),
            const SizedBox(height: 8),
            _buildMetricRow('Inactive %', '11.14%', isDark),
          ],
        ),
      );
    });
  }

  Widget _buildMetricRow(String label, String value, bool isDark) {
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
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
