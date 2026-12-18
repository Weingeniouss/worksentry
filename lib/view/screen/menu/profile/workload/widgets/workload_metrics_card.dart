// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class WorkloadMetricsCard extends StatelessWidget {
  const WorkloadMetricsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    final List<Map<String, String>> metrics = [
      {
        'label': AppString.capacityLabel,
        'value': AppString.capacityValueText,
        'sub': AppString.capacitySubText,
      },
      {
        'label': AppString.allocatedLabel,
        'value': AppString.allocatedValueText,
        'sub': AppString.allocatedSubText,
      },
      {
        'label': AppString.loggedLabel,
        'value': AppString.loggedValueText,
        'sub': AppString.loggedSubText,
      },
      {
        'label': AppString.utilizationLabel,
        'value': AppString.utilizationValueText,
        'sub': AppString.utilizationSubText,
      },
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildTile(
                  label: metrics[0]['label']!,
                  value: metrics[0]['value']!,
                  sub: metrics[0]['sub']!,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTile(
                  label: metrics[1]['label']!,
                  value: metrics[1]['value']!,
                  sub: metrics[1]['sub']!,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTile(
                  label: metrics[2]['label']!,
                  value: metrics[2]['value']!,
                  sub: metrics[2]['sub']!,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildTile(
                  label: metrics[3]['label']!,
                  value: metrics[3]['value']!,
                  sub: metrics[3]['sub']!,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildTile({
    required String label,
    required String value,
    required String sub,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.getCardColor(isDark),
        borderRadius: BorderRadius.circular(18),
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
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
              Icon(
                AppIcon.infoOutline,
                size: 14,
                color: AppColor.getInputHintColor(isDark),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            sub,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w400,
              color: AppColor.getInputHintColor(isDark),
            ),
          ),
        ],
      ),
    );
  }
}
