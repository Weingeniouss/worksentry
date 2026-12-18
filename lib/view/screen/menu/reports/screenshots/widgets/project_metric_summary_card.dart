// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class ProjectMetricSummaryCard extends StatelessWidget {
  const ProjectMetricSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    final List<Map<String, dynamic>> metrics = [
      {'label': 'Total', 'value': '4h 30m'},
      {'label': 'Tracked', 'value': '3h 55m'},
      {
        'label': 'Productive',
        'value': '3h 51m',
        'dotColor': AppColor.productiveGreen,
      },
      {
        'label': 'Non-productive',
        'value': '0h 00m',
        'dotColor': AppColor.nonProductiveRed,
      },
      {
        'label': 'Inactive',
        'value': '0h 35m',
        'dotColor': AppColor.inactiveAmber,
      },
      {'label': 'Manual (approved)', 'value': '0h 00m'},
      {'label': 'Idle (approved)', 'value': '0h 00m'},
      {'label': 'Break', 'value': '0h 29m'},
      {
        'label': 'Productive %',
        'value': '38.55%',
        'dotColor': AppColor.productiveGreen,
      },
      {
        'label': 'Non-productive %',
        'value': '0%',
        'dotColor': AppColor.nonProductiveRed,
      },
      {
        'label': 'Neutral %',
        'value': '0.67%',
        'dotColor': AppColor.neutralSlate,
      },
      {
        'label': 'Inactive %',
        'value': '5.84%',
        'dotColor': AppColor.inactiveAmber,
      },
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      final List<Widget> rows = [];
      for (int i = 0; i < metrics.length; i += 2) {
        final item1 = metrics[i];
        final item2 = (i + 1 < metrics.length) ? metrics[i + 1] : null;

        rows.add(
          Row(
            children: [
              Expanded(child: _buildMetricCard(item1, isDark)),
              const SizedBox(width: 12),
              Expanded(
                child: item2 != null
                    ? _buildMetricCard(item2, isDark)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        );

        if (i + 2 < metrics.length) {
          rows.add(const SizedBox(height: 12));
        }
      }

      return Column(children: rows);
    });
  }

  Widget _buildMetricCard(Map<String, dynamic> item, bool isDark) {
    final String label = item['label'];
    final String value = item['value'];
    final Color? dotColor = item['dotColor'];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    if (dotColor != null) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: dotColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                    ],
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                AppIcon.infoOutline,
                size: 14,
                color: AppColor.getInputHintColor(isDark),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
        ],
      ),
    );
  }
}
