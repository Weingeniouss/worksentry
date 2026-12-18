// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class AttendanceMetricsGrid extends StatelessWidget {
  const AttendanceMetricsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    final List<Map<String, dynamic>> metrics = [
      {
        'label': AppString.presentLabel,
        'count': AppString.presentCount,
        'dotColor': AppColor.productiveGreen,
        'icon': AppIcon.personOutline,
      },
      {
        'label': AppString.absentLabel,
        'count': AppString.absentCount,
        'dotColor': AppColor.nonProductiveRed,
        'icon': Icons.person_off_outlined,
      },
      {
        'label': AppString.lateLabel,
        'count': '16',
        'dotColor': AppColor.inactiveAmber,
        'icon': AppIcon.accessTime,
      },
      {
        'label': AppString.leftEarlyLabel,
        'count': '0',
        'dotColor': AppColor.inactiveAmber,
        'icon': Icons.logout_rounded,
      },
      {
        'label': 'On time',
        'count': '3',
        'dotColor': AppColor.primaryButton,
        'icon': AppIcon.eventAvailable,
      },
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: metrics.map<Widget>((item) {
            return Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: SizedBox(
                width: 155,
                child: _buildMetricCard(
                  label: item['label'],
                  count: item['count'],
                  dotColor: item['dotColor'],
                  icon: item['icon'],
                  isDark: isDark,
                ),
              ),
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildMetricCard({
    required String label,
    required String count,
    required Color dotColor,
    required IconData icon,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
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
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Icon(
                      icon,
                      size: 15,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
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
          const SizedBox(height: 12),
          Text(
            count,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
        ],
      ),
    );
  }
}
